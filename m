Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848681;
	b=sQ9YdpEzkvwMMseThXsSb0cbiRD9DhDV9wgQx47adl7vk5/DnAycPzfHON7ZJ6VBan4G
	 evXJbl5J5L6wsQuMO6/NwmfP73gPp8UZ0bQldmkeqpWzHFGR6gS+87/ZuyXG9DZtlNsNA
	 A1QFXQWKJI/0z7qaMSmRQC1IDnmTTnDFT9Zs/USjYAwfg6fM+9k8cBEGVUbY0t9jOZl8f
	 1LDFYqqCZejvlJF046T+FFYt7IRVMzPn9Wcew1l728L+HUTN8T6hWIs+4RjlQ+E8nlvR4
	 gyC/brCQsozl8vWn5VoIxxJkd53cF6TpRRerdf++k+8IRbKs1WVedxQnOb9FOK5kpqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848681;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=3zeGK2WfQsqHNUmZAwBoOlRsNXKPyJCPvkTRKTu7cEc=;
	b=WpHSidlFExnvy4YaXfF4E1ikO8AeyTbWH50LJHdhruQcFhgpAXuGdeBe7jU57dq2oj6R
	 1oItjc068K3CRBMg+2i6vIK8U48GHuL+oPySn1EqgvvAOj+89mNIhvDNawfKpjs5JyooM
	 Ec0F8BXUfAkyIlkEkM+gCY+/vAwTgGYLgEt6uk5uu7NDrMeBy6QayQ+L7arpfhRgQn6/A
	 RuYKkQwjkqGwyZpW0symgSvUErSocLVSxdT4xo2OLnMFlSxHGvOI6q7fOwGfepcREPsEb
	 K3Tv53mt4TzgVumxa9PXaIvR6yuyweQ+WVULCdKt4yIfqP+EQkl9D/nWhAjVmXXONfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NXDZ0tyJ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CC1606A339;
	Wed,  9 Dec 2026 20:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CC1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NXDZ0tyJ
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7058abda6;
	Thu, 10 Dec 2026 04:37:54 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] SUNRPC: set sysfs back-pointers before publishing the
 kobjects
Message-Id: <17858404-B0C8-4FF0-B3D0-9320DB4DB8E4@stu.pku.edu.cn>
Date: Thu, 10 Dec 2026 04:37:44 +0800
Cc: NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>,
 Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Trond Myklebust <trondmy@kernel.org>,
 Anna Schumaker <anna@kernel.org>,
 Chuck Lever <cel@kernel.org>,
 Jeff Layton <jlayton@kernel.org>,
 linux-nfs@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25c86e74403a1kunmd52f31495d171
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSR0aVk1DGkodTUhLSU9MHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=NXDZ0tyJqrK+IbOkckPTDBbjVae9JCEnDRJ2xAj3wtpPZcnmm+Asg1dm8zO/v+FBjT+kz2wx99MRIcch92LIScanjGEDsqn5EHMxX6sMCDzzyF1Ii/4KUrHfXE5tKBcTYhD3YDx+oUYdsRLQUZXMgc+F0Y+npLkn3VhIQjSlO2A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=3zeGK2WfQsqHNUmZAwBoOlRsNXKPyJCPvkTRKTu7cEc=;
	h=date:mime-version:subject:message-id:from;

rpc_sysfs_client_alloc() creates the clnt-<n> kobject together with its
attribute files (rpc_version, rpc_program, rpc_max_connect) by way of
kobject_init_and_add(), but rpc_client->clnt is only assigned afterwards
in rpc_sysfs_client_setup().  rpc_sysfs_client_kobj_get_clnt(), the
helper behind the three attribute show callbacks, dereferences the
client in refcount_inc_not_zero(&ret->cl_count); the "<closed>" checks
in the show callbacks only run after it returns, so they cannot catch a
client that has not been assigned yet.

The attributes are already visible and world-readable when
kobject_init_and_add() returns, so reading one of them, say
/sys/kernel/sunrpc/rpc-clients/clnt-<n>/rpc_version, concurrent with
client creation faults on address 0 while c->clnt is still NULL, and the
kernel kills the reader with an oops:

 BUG: KASAN: null-ptr-deref in rpc_sysfs_clnt_version_show+0x7d/0x1a0
 Read of size 4 at addr 0000000000000000 by task cat/1670
 Call Trace:
  <TASK>
  rpc_sysfs_clnt_version_show+0x7d/0x1a0
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  copy_splice_read+0x2e5/0x590
  do_splice_direct+0xe8/0x160
  do_sendfile+0x5a2/0x670
  __x64_sys_sendfile64+0x142/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000000
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI
 RIP: 0010:rpc_sysfs_clnt_version_show+0x85/0x1a0

(from a v7.3 KASAN test kernel running the unmodified sunrpc code, with
a test module holding kobject_init_and_add() for 3 s per hit with a
kretprobe while a reader loop reads the client attributes in parallel)

rpc_sysfs_xprt_alloc()/rpc_sysfs_xprt_setup() publish the xprt-* kobject
before rpc_xprt->xprt is set, too.  The xprt attribute callbacks happen
to go through xprt_get(), which tolerates a NULL xprt and reports
"<closed>", so only the client attributes crash, but the back-pointer is
just as dangling during the window.

Pass the owning rpc_clnt into rpc_sysfs_client_alloc() and assign both
back-pointers inside the alloc functions, before kobject_init_and_add()
publishes the kobjects, so that a reader which catches the window sees a
consistent object.

Fixes: 88efd79c3f1d ("sunrpc: Add a sysfs files for rpc_clnt =
information")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 net/sunrpc/sysfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

Tested on a v7.3 KASAN + lockdep kernel built from the unmodified
source: with the test package churning RPC clients and a reader loop
reading the client attributes while a kretprobe module holds each
kobject_init_and_add() for 3 s, the null-pointer fault above came out in
4/4 runs (42, 151, 113 and 124 reader crashes, in
rpc_sysfs_clnt_version_show() and rpc_sysfs_clnt_program_show()).
With this patch applied and the
kernel rebuilt, the same package and script read the expected values in
all 8 held windows and produced no fault in 1/1 run; the only kernel
output besides normal values were two unrelated refcount_t WARNs from
readers racing the package's client teardown, which this patch does not
address.  On master b83b037f934ea2bc the patch applies with git am and
is checkpatch --strict clean; nothing else has touched
net/sunrpc/sysfs.c in between.

A reproducer is available privately on request.

diff --git a/net/sunrpc/sysfs.c b/net/sunrpc/sysfs.c
index e638b92b7ad1..abcb9328e39a 100644
--- a/net/sunrpc/sysfs.c
+++ b/net/sunrpc/sysfs.c
@@ -662,6 +662,7 @@ void rpc_sysfs_exit(void)
=20
 static struct rpc_sysfs_client *rpc_sysfs_client_alloc(struct kobject =
*parent,
 						       struct net *net,
+						       struct rpc_clnt =
*clnt,
 						       int clid)
 {
 	struct rpc_sysfs_client *p;
@@ -669,6 +670,7 @@ static struct rpc_sysfs_client =
*rpc_sysfs_client_alloc(struct kobject *parent,
 	p =3D kzalloc_obj(*p);
 	if (p) {
 		p->net =3D net;
+		p->clnt =3D clnt;
 		p->kobject.kset =3D rpc_sunrpc_kset;
 		if (kobject_init_and_add(&p->kobject, =
&rpc_sysfs_client_type,
 					 parent, "clnt-%d", clid) =3D=3D =
0)
@@ -709,6 +711,7 @@ static struct rpc_sysfs_xprt =
*rpc_sysfs_xprt_alloc(struct kobject *parent,
 	p =3D kzalloc_obj(*p, gfp_flags);
 	if (!p)
 		goto out;
+	p->xprt =3D xprt;
 	p->kobject.kset =3D rpc_sunrpc_kset;
 	if (kobject_init_and_add(&p->kobject, &rpc_sysfs_xprt_type,
 				 parent, "xprt-%d-%s", xprt->id,
@@ -731,13 +734,12 @@ void rpc_sysfs_client_setup(struct rpc_clnt *clnt,
 		return;
=20
 	rpc_client =3D rpc_sysfs_client_alloc(rpc_sunrpc_client_kobj,
-					    net, clnt->cl_clid);
+					    net, clnt, clnt->cl_clid);
 	if (rpc_client) {
 		char name[] =3D "switch";
 		int ret;
=20
 		clnt->cl_sysfs =3D rpc_client;
-		rpc_client->clnt =3D clnt;
 		rpc_client->xprt_switch =3D xprt_switch;
 		kobject_uevent(&rpc_client->kobject, KOBJ_ADD);
 		ret =3D sysfs_create_link_nowarn(&rpc_client->kobject,
@@ -786,7 +788,6 @@ void rpc_sysfs_xprt_setup(struct rpc_xprt_switch =
*xprt_switch,
 	rpc_xprt =3D rpc_sysfs_xprt_alloc(&switch_obj->kobject, xprt, =
gfp_flags);
 	if (rpc_xprt) {
 		xprt->xprt_sysfs =3D rpc_xprt;
-		rpc_xprt->xprt =3D xprt;
 		rpc_xprt->xprt_switch =3D xprt_switch;
 		kobject_uevent(&rpc_xprt->kobject, KOBJ_ADD);
 	}
--=20
2.43.0

