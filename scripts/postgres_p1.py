from pathlib import Path
import os,json,secrets,socket,subprocess,argparse
import psycopg
from psycopg import sql
ROOT=Path(__file__).resolve().parents[1]
LOCAL=ROOT/'.local'
DATA=LOCAL/'postgres-data'
CONFIG=LOCAL/'postgres_config.json'
BIN=Path(os.environ.get('P1_PG_BIN','C:/Program Files/PostgreSQL/18/bin'))
def cmd(*args,check=True):
    start='start' in args
    p=subprocess.run([str(BIN/args[0]),*args[1:]],stdout=subprocess.DEVNULL if start else subprocess.PIPE,
       stderr=subprocess.DEVNULL if start else subprocess.PIPE,text=True,encoding='utf-8',errors='replace',
       timeout=90,creationflags=subprocess.CREATE_NO_WINDOW if os.name=='nt' else 0)
    if check and p.returncode:raise RuntimeError(f'{args[0]} falló. {p.stdout or ""} {p.stderr or ""}; consultar .local/postgres.log')
    return p
def connect(c,role='owner',db=None):
    i=c[role]
    return psycopg.connect(host='127.0.0.1',port=c['port'],dbname=db or c['dbname'],user=i['user'],password=i['password'],connect_timeout=5)
def start():
    LOCAL.mkdir(exist_ok=True)
    if not CONFIG.exists():
        if DATA.exists():raise RuntimeError('Datos sin configuración privada; revisión requerida.')
        c={'host':'127.0.0.1','port':55433,'dbname':'p1_crm_b2b',
           'admin':{'user':'p1_admin','password':secrets.token_urlsafe(32)},
           'owner':{'user':'p1_owner','password':secrets.token_urlsafe(32)},
           'reader':{'user':'p1_lectura','password':secrets.token_urlsafe(32)}}
        CONFIG.write_text(json.dumps(c,indent=2),encoding='utf-8')
    c=json.loads(CONFIG.read_text(encoding='utf-8'))
    if not (DATA/'PG_VERSION').exists():
        pw=LOCAL/'initdb_password.tmp';pw.write_text(c['admin']['password'],encoding='utf-8')
        try:cmd('initdb.exe','-D',str(DATA),'-U',c['admin']['user'],'--encoding=UTF8','--locale=C','--auth-host=scram-sha-256','--auth-local=scram-sha-256','--pwfile',str(pw))
        finally:pw.unlink(missing_ok=True)
        with (DATA/'postgresql.conf').open('a',encoding='utf-8') as f:
            f.write("\nlisten_addresses='127.0.0.1'\nport="+str(c['port'])+"\ntimezone='America/Bogota'\npassword_encryption='scram-sha-256'\nshared_buffers='64MB'\nmax_connections=20\n")
    if cmd('pg_ctl.exe','-D',str(DATA),'status',check=False).returncode:
        with socket.socket() as probe:probe.bind(('127.0.0.1',c['port']))
        cmd('pg_ctl.exe','-D',str(DATA),'-l',str(LOCAL/'postgres.log'),'-w','start')
    with connect(c,'admin','postgres') as conn:
        conn.autocommit=True
        if Path(conn.execute('SHOW data_directory').fetchone()[0]).resolve()!=DATA.resolve():raise RuntimeError('Instancia ajena a P1.')
        for k in ['owner','reader']:
            i=c[k]
            if not conn.execute('SELECT 1 FROM pg_roles WHERE rolname=%s',(i['user'],)).fetchone():
                conn.execute(sql.SQL('CREATE ROLE {} LOGIN PASSWORD {}').format(sql.Identifier(i['user']),sql.Literal(i['password'])))
        if not conn.execute('SELECT 1 FROM pg_database WHERE datname=%s',(c['dbname'],)).fetchone():
            conn.execute(sql.SQL("CREATE DATABASE {} OWNER {} TEMPLATE template0 ENCODING 'UTF8'").format(sql.Identifier(c['dbname']),sql.Identifier(c['owner']['user'])))
        conn.execute(sql.SQL('REVOKE ALL ON DATABASE {} FROM PUBLIC').format(sql.Identifier(c['dbname'])))
        conn.execute(sql.SQL('GRANT CONNECT ON DATABASE {} TO {}').format(sql.Identifier(c['dbname']),sql.Identifier(c['reader']['user'])))
    print('Instancia privada de P1 disponible; credenciales excluidas de Git.')
if __name__=='__main__':
    p=argparse.ArgumentParser(description='Instancia PostgreSQL privada de P1.');p.add_argument('action',choices=['start','stop','status']);a=p.parse_args()
    if a.action=='start':start()
    elif a.action=='stop':cmd('pg_ctl.exe','-D',str(DATA),'-m','fast','-w','stop');print('Instancia detenida; datos conservados.')
    else:
        result=cmd('pg_ctl.exe','-D',str(DATA),'status',check=False);print(result.stdout or result.stderr);raise SystemExit(result.returncode)
