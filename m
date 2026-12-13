Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166947;
	b=YeotzyterBvurN4BdhH12YYgQcHrVpkaDFcOYaqRHfLVQtivNA0k79ps921MFkfk2Tt8
	 h0FKmPr4Ke2NIc8EYFTCZ36IQZBwpYh6koA7tQIxml4JoFvj2YosKI0cwaiXg65Suz0jH
	 EPfisllpSKZRmHKwncb4B9AFYfXZ+cYxLKSS8cR7j3N9SxlvJhaVVDagf6BiUe7psI/Xp
	 ff3pHYlsVGTH9beIpFixJN+LNyI5TsKOXQbbPvupdknHH0KT8H68orVPKN0mknRrxvRzc
	 OP/5FHYWtwDFCOaXU8L5F3og4s1l8/7mRRXpJ2LWIEDys7ADkTbaC+GWOCs59zMPJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tMRmj8wOdnHXWAyyFEczN3iknwHgvhTqPB5/bFgyRsw=;
	b=eAJ/TAJun6Ej2+7hF0iF3/JGwtPM6IQABLkNADxxqNcf6ZtU4Q7LtBlv0ddqOM3KOZM/
	 WIwEdvo2KuY0vMNvIQT1+HtzsL33MK2MPXpF3OtRARQfcZiitlw3WfS7auAp6LKrccsTA
	 1GmNhQvvVcuxJzcYTN6kum7dd/pdozGij1+OqngVSfAhtXOc8NIRXDxWVLQy9OoW5e6an
	 qcpoYH2iCzZBzTEveGaUSZRPL5JFmrSGqMhF7nl6cLyMWxcfEdS9epbE+LFFRddacFRvi
	 ErR6KgC8l8P2rTQkrq+W4NgIuNp7W+ErrffYkejcIInGna7K2qoS52LvSShhhmJXEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vastdata.com;
	spf=pass smtp.mailfrom=vastdata.com;
	dkim=pass header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b="FlPre/E3";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CEB606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 13:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vastdata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vastdata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b=FlPre/E3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1040498f8f.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 05:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=vastdata.com; s=google; t=1797166945; x=1797771745; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tMRmj8wOdnHXWAyyFEczN3iknwHgvhTqPB5/bFgyRsw=;
        b=FlPre/E34XUPGQLcIT9d5GZc9/rbUtihUQqcSmhr4Osaap21c00CC1S6oxjgrDdN9u
         8+bgZ71N0cRO5AhLA9Dmc4ugct4AbhT9LENzwiPBQ9sTrud9zuLw9brC51/hCvJdnm7j
         +i53E2X9RYqXBPkDjuiwXSaToAeaCIc/RZwJi59GazTW0YZPPzPn1b/qCndovVDi6gU/
         Yqr6jbLPKE+fN58YbuXYgViKZuKw3Laj89FSG/++oW8UWB2zxHPRgJHXiwIfxJVZi2L1
         qLRi1JOeXgJYo6Ccb0dbJigR6ri3mWDs0Eb5vk666v4BbUCF15U0iyyYDUZ0XFhOLy1O
         /GLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166945; x=1797771745;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tMRmj8wOdnHXWAyyFEczN3iknwHgvhTqPB5/bFgyRsw=;
        b=pt0Xy+mp6MVBsAauqXUvWCKtCRf5ii00XOUVe69ztMerY0ELtj4kfyE6LSUlPPHvfQ
         uE4ab42MDnKpUMKYEjFZp8AfjmskGTJFHJIYZ8im8v2NfNqMKgiH1KG3PNFiMED8zlgG
         isqEdhUtRNAgOxnmIfdC3D0L1eOD1ijMUij1kqbtcfrk8etal+Oq7PvIvL7wbaXfocxJ
         5AmFHQ9sKNkz/zmuiEf7jToU48WLE4+iyjvwXTEhLC0dSTvR++TWe1GE7hekWJVrnJKz
         0cj1RGTX+pLRRNZRLJjNDDxK8rhMiSmoDrcG4P1a5Eu+jIfOmfdpBaEc06q847iz6gMj
         NEoA==
X-Gm-Message-State: AB4q+uHJYuVmK5SNz+I84lCSlwFNEvx4CeRp3tXYR4SUiDX7WqgxQKsZ
	ZWBKZrjQCKUPnB5wdI3WEj479m703NSjTgLlOl7iDr1jkkQ2lJUoCHEcM5pkyNWj8Sk=
X-Gm-Gg: AZFdTZfbQj99xa4xysiZex8QAWMLEkd9tfWUum2T1OrfRzZLh1jRbuNjgFSphan0A8L
	WcDzlVV39yhOGv0g9Mg6t+WFNzE+MdOrnHOwj60ZnORKBxFeJC/DN8ZUUAHYTKXiqavip57lIWA
	pMUU7pQia7z+KVT2zWti1vQHkUEzPdITLTynDRRi3GRhnOAvCH+n5hOuNQr3bOgFKtpSNTgdLb5
	i9sp8Lbr1dS6KxhKfFN8ALzh6ylKCkk4UblrfiJLN4nrgOqXdxnxG1wd6PLTHCTQXQSemGy5h5k
	LyCmFweBxMin9NVqjmwPJzJSrEilE+pvWLv1CtHl/e2Cw6f7mo4Lmys5aA68409bYgmcAsANd2+
	HM05+lMLzKQGL8idmdZnEUejs4ibFomEyeqiB9FUrw641z5dMzReF3m5To+1Z8TUGDc7NlENzpB
	qaiqw+Q+5YCltcPHhxSULP7xeIoXBNSvS/fVT+Pqv5C6QFSFCmNdpqSwUaQZ0MzAoBCaKDmNQ2+
	v7qF2R/LnZ676F+dr6fkoOA7VIVL29nldJRVtnUUFHUnfwrn/QgVP9MMcVp3zf3jw5uD4fMLdzc
	y581H6az3ChrckaTYAdSbLHXQIUIPi9nwN12btrtEFNvWFauPvf5eFh/XTdytH906hg2blMgvvJ
	rpKucQQ==
X-Received: by 2002:a5d:5849:0:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4e4e35ef97amr7367833f8f.1.1797166945469;
        Sun, 13 Dec 2026 05:02:25 -0800 (PST)
Received: from gmail.com ([192.116.95.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73adc9sm3633415f8f.58.2026.12.13.05.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:02:23 -0800 (PST)
Date: Sun, 13 Dec 2026 15:02:20 +0200
From: Dan Aloni <dan.aloni@vastdata.com>
To: trond.myklebust@hammerspace.com, anna.schumaker@hammerspace.com
Cc: linux-nfs@vger.kernel.org, 
	Itzcak Pechtalt <itzcak.pechtalt@vastdata.com>
Subject: Repro scripts for: NFS: prevent matching against uninitialised
 dentry->d_time
Message-ID: <epnvjglq4yofaptm23s4yadxko7gxdfwkip43yhi3a2npxasee@qzqcmsu4rvbr>
References: <20261213124433.1477416-1-dan.aloni@vastdata.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="efjcdu4fut5dkwqo"
Content-Disposition: inline
In-Reply-To: <20261213124433.1477416-1-dan.aloni@vastdata.com>


--efjcdu4fut5dkwqo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 2026-12-13 14:44:33, Dan Aloni wrote:
> We saw an issue where an NFSv3 open or stat kept returning a stale answer for a
> name whose parent directory changed: the file that used to have that name, or
> ENOENT for a name that now exists.  The answer sticks until the directory
> changes again.  Most uninitialized values fail the comparison, so the next open
> or stat looks the name up and returns the current file.
[..]

I've attached repro helpers for the original issue, that help to reach
the uninitialized read site.

-- 
Dan Aloni

--efjcdu4fut5dkwqo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment;
	filename="0001-NFS-ONLY-for-debugging-log-dentry-d_time-stores-and-.patch"

From b45e7eeb2e24b18678c3d8f0256337ee3281d288 Mon Sep 17 00:00:00 2001
From: Dan Aloni <dan.aloni@vastdata.com>
Date: Thu, 10 Dec 2026 18:55:42 +0200
Subject: [PATCH] NFS: ONLY for debugging - log dentry->d_time stores and reads

printk() lines prefixed NFS_D_TIME record every store, skipped store,
and read of dentry->d_time. A read-deleg, read-verify, or rmw
with no earlier store for that dentry pointer consumed a word nobody
wrote. release marks the end of the allocation so a recycled slab
address is not paired with an older store.

skip-store is the early return in nfs_set_verifier_locked() that leaves
the word untouched. extra is the rejected verifier and cookie is the
parent change attribute. read-verify puts the parent cookie in extra.
rmw is the delegation-return mask, logged before d_time &= ~1UL.

This does not initialise d_time.

Assisted-by: Grok 4.7 xhigh
Signed-off-by: Dan Aloni <dan.aloni@vastdata.com>
---
 fs/nfs/dir.c | 45 ++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index b1177ed711564..65a77901bbcf0 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1428,9 +1428,28 @@ static bool nfs_test_verifier_delegated(unsigned long verf)
 	return verf & 1;
 }
 
+/*
+ * extra: store/read-deleg/release = 0; skip-store = rejected verf;
+ *        read-verify = parent change cookie; rmw = d_time with bit 0 cleared.
+ * cookie: parent change cookie on skip-store, otherwise 0.
+ */
+static void nfs_d_time_log(const char *op, struct dentry *dentry,
+			   unsigned long d_time, unsigned long extra,
+			   unsigned long cookie)
+{
+	printk(KERN_INFO
+		"NFS_D_TIME: %s dentry=%p name=%pd inode=%p flags=%#x "
+		"d_time=%#lx extra=%#lx cookie=%#lx\n",
+		op, dentry, dentry, d_inode(dentry), dentry->d_flags,
+		d_time, extra, cookie);
+}
+
 static bool nfs_verifier_is_delegated(struct dentry *dentry)
 {
-	return nfs_test_verifier_delegated(dentry->d_time);
+	unsigned long t = dentry->d_time;
+
+	nfs_d_time_log("read-deleg", dentry, t, 0, 0);
+	return nfs_test_verifier_delegated(t);
 }
 
 static void nfs_set_verifier_locked(struct dentry *dentry, unsigned long verf)
@@ -1438,12 +1457,16 @@ static void nfs_set_verifier_locked(struct dentry *dentry, unsigned long verf)
 	struct inode *inode = d_inode(dentry);
 	struct inode *dir = d_inode_rcu(dentry->d_parent);
 
-	if (!dir || !nfs_verify_change_attribute(dir, verf))
+	if (!dir || !nfs_verify_change_attribute(dir, verf)) {
+		nfs_d_time_log("skip-store", dentry, dentry->d_time, verf,
+			       dir ? nfs_save_change_attribute(dir) : 0);
 		return;
+	}
 	if (NFS_PROTO(dir)->have_delegation(dir, FMODE_READ, 0) ||
 	    (inode && NFS_PROTO(inode)->have_delegation(inode, FMODE_READ, 0)))
 		nfs_set_verifier_delegated(&verf);
 	dentry->d_time = verf;
+	nfs_d_time_log("store", dentry, verf, 0, 0);
 }
 
 /**
@@ -1475,8 +1498,11 @@ static void nfs_clear_verifier_file(struct inode *inode)
 		spin_lock(&alias->d_lock);
 		dir = d_inode_rcu(alias->d_parent);
 		if (!dir ||
-		    !NFS_PROTO(dir)->have_delegation(dir, FMODE_READ, 0))
+		    !NFS_PROTO(dir)->have_delegation(dir, FMODE_READ, 0)) {
+			nfs_d_time_log("rmw", alias, alias->d_time,
+				       alias->d_time & ~1UL, 0);
 			nfs_unset_verifier_delegated(&alias->d_time);
+		}
 		spin_unlock(&alias->d_lock);
 	}
 }
@@ -1493,6 +1519,8 @@ static void nfs_clear_verifier_directory(struct inode *dir)
 		hlist_entry(dir->i_dentry.first, struct dentry, d_alias);
 
 	spin_lock(&this_parent->d_lock);
+	nfs_d_time_log("rmw", this_parent, this_parent->d_time,
+		       this_parent->d_time & ~1UL, 0);
 	nfs_unset_verifier_delegated(&this_parent->d_time);
 	dentry = d_first_child(this_parent);
 	hlist_for_each_entry_from(dentry, d_sib) {
@@ -1503,6 +1531,8 @@ static void nfs_clear_verifier_directory(struct inode *dir)
 		    NFS_PROTO(inode)->have_delegation(inode, FMODE_READ, 0))
 			continue;
 		spin_lock_nested(&dentry->d_lock, DENTRY_D_LOCK_NESTED);
+		nfs_d_time_log("rmw", dentry, dentry->d_time,
+			       dentry->d_time & ~1UL, 0);
 		nfs_unset_verifier_delegated(&dentry->d_time);
 		spin_unlock(&dentry->d_lock);
 	}
@@ -1535,10 +1565,14 @@ EXPORT_SYMBOL_GPL(nfs_clear_verifier_delegated);
 
 static int nfs_dentry_verify_change(struct inode *dir, struct dentry *dentry)
 {
+	unsigned long t = dentry->d_time;
+
+	nfs_d_time_log("read-verify", dentry, t,
+		       nfs_save_change_attribute(dir), 0);
 	if (nfs_server_capable(dir, NFS_CAP_CASE_INSENSITIVE) &&
 	    d_really_is_negative(dentry))
-		return dentry->d_time == inode_peek_iversion_raw(dir);
-	return nfs_verify_change_attribute(dir, dentry->d_time);
+		return t == inode_peek_iversion_raw(dir);
+	return nfs_verify_change_attribute(dir, t);
 }
 
 /*
@@ -1969,6 +2003,7 @@ static void nfs_dentry_iput(struct dentry *dentry, struct inode *inode)
 
 static void nfs_d_release(struct dentry *dentry)
 {
+	nfs_d_time_log("release", dentry, dentry->d_time, 0, 0);
 	/* free cached devname value, if it survived that far */
 	if (unlikely(dentry->d_fsdata)) {
 		if (dentry->d_flags & DCACHE_NFSFS_RENAMED)
-- 
2.52.0


--efjcdu4fut5dkwqo
Content-Type: application/x-sh
Content-Disposition: attachment; filename="uninitialized-d_time-repro.sh"
Content-Transfer-Encoding: quoted-printable

#!/bin/bash=0A#=0A# Demo: NFS reads an uninitialized dentry->d_time.=0A#=0A=
# Copy this one file to both VMs. The client kernel must be the build=0A# t=
hat prints "NFS_D_TIME:" lines from fs/nfs (printk, not rate-limited).=0A#=
=0A# How to run=0A# ----------=0A# 1. On the server VM (the machine that ex=
ports the directory), start=0A#    this first and leave it running:=0A#=0A#=
        sudo ./uinitialized-d_time-rerpo.sh server=0A#=0A# 2. On the client=
 VM, within about two minutes:=0A#=0A#        sudo ./uinitialized-d_time-re=
rpo.sh client=0A#=0A# That runs NFSv3 and then NFSv4.1. To run only the NFS=
v3 half, pass=0A# v3 on both VMs:=0A#=0A#        sudo ./uinitialized-d_time=
-rerpo.sh server v3=0A#        sudo ./uinitialized-d_time-rerpo.sh client v=
3=0A#=0A# The client prints the kernel lines and either "REPRODUCED" or=0A#=
 "NOT REPRODUCED" for each half it runs. REPRODUCED means a read of=0A# d_t=
ime saw a value other than 0. That 0 is what ->d_init writes=0A# before the=
 dentry is published, so a read of 0x0 is reported as=0A# NOT REPRODUCED. T=
he server half exits after it has created the=0A# trigger files for the hal=
ves it is running. Run the server again=0A# before each client run. The cli=
ent half clears the kernel log=0A# (dmesg -C) at the start of each half.=0A=
#=0A# A second run can sit on the NFSv4.1 half for up to a minute when=0A# =
that half is enabled. After nfsd recalls a directory delegation it=0A# refu=
ses to grant that directory again for 30 to 60 seconds. Both=0A# halves wai=
t that out.=0A#=0A# What the two halves show=0A# ------------------------=
=0A# NFSv3. One process primes the directory access cache, the server=0A# c=
reates a file locally, and that same process looks up a missing=0A# name tw=
ice. The first lookup saves the directory cookie, the LOOKUP=0A# reply move=
s the cookie, and nfs_set_verifier returns without writing=0A# d_time. The =
second lookup's revalidate reads that word (read-verify).=0A# REPRODUCED wh=
en that word is something other than 0.=0A#=0A# NFSv4.1, unless the second =
argument is v3. access() only arms a=0A# directory-delegation request. The =
following stat is the GETATTR that=0A# sends GET_DIR_DELEGATION, which is w=
hy this mount uses actimeo=3D0. A=0A# local create on the server then recal=
ls the delegation while the=0A# mount is still up. The recall does d_time &=
=3D ~1 on the mount root=0A# (rmw). That dentry comes from d_obtain_root an=
d never goes through=0A# nfs_set_verifier. REPRODUCED when that word is som=
ething other than 0.=0A#=0A# Edit the three variables below if this lab use=
s different names.=0A# Mount with sec=3Dsys. A sec=3Dkrb5 mount fails for a=
 user with no=0A# credential cache. Do not drop_caches, and do not ls or st=
at the=0A# mount yourself while a half is running. The sleeps below are the=
=0A# synchronization: the NFSv3 client must not look at the export=0A# betw=
een the server's create and the missing-name lookup. On the=0A# NFSv4.1 hal=
f the server checks for the signal every few seconds=0A# instead of polling=
: nfsd grants a directory delegation with=0A# inode_trylock, and a concurre=
nt stat makes that grant fail.=0A#=0A# Override without editing: SERVER, EX=
PORT, and MNT in the environment.=0A=0Aset -uo pipefail=0A=0ASERVER=3D"${SE=
RVER:-server.nfs-testing.com}"=0AEXPORT=3D"${EXPORT:-/opt/export}"=0AMNT=3D=
"${MNT:-/mnt/export}"=0A=0AV3_GO=3D".dtime-repro-v3-go"=0AV4_GO=3D".dtime-r=
epro-v4-go"=0A# Server waits this long after the v3 go-file appears, so the=
 client's=0A# CREATE reply has been applied before the directory changes ag=
ain.=0ASERVER_SETTLE=3D1=0A# Client waits this long after its CREATE return=
s before the lookup.=0ACLIENT_V3_WAIT=3D3=0A=0Ausage() {=0A	cat <<EOF=0AUsa=
ge:=0A  sudo $0 server [v3]    # on the NFS server, start this first=0A  su=
do $0 client [v3]    # on the NFS client, start this second=0A=0AThe defaul=
t runs the NFSv3 half and then the NFSv4.1 half.=0Av3 runs only the NFSv3 h=
alf. Pass the same argument on both VMs.=0A=0AEnvironment (optional): SERVE=
R EXPORT MNT=0ADefaults: SERVER=3D$SERVER EXPORT=3D$EXPORT MNT=3D$MNT=0AEOF=
=0A}=0A=0Aneed_root() {=0A	if [[ ${EUID:-$(id -u)} -ne 0 ]]; then=0A		echo =
"Run as root: sudo $0 ${1:-}${CLIENT_ARGS}" >&2=0A		exit 1=0A	fi=0A}=0A=0Aw=
ait_for_file() {=0A	local path=3D$1 secs=3D$2=0A	local deadline=3D$(( $(dat=
e +%s) + secs ))=0A=0A	echo "Waiting up to ${secs}s for ${path}"=0A	while [=
[ $(date +%s) -lt $deadline ]]; do=0A		if [[ -e $path ]]; then=0A			return =
0=0A		fi=0A		sleep 0.2=0A	done=0A	echo "Timed out waiting for ${path}." >&2=
=0A	echo "On the client: sudo $0 client${CLIENT_ARGS}" >&2=0A	return 1=0A}=
=0A=0Aserver_main() {=0A	local mode=3D$1=0A	local fstype=0A=0A	if [[ ! -d $=
EXPORT ]]; then=0A		echo "No such export directory: $EXPORT" >&2=0A		echo "=
Run this on the server VM, or set EXPORT=3D..." >&2=0A		exit 1=0A	fi=0A	fst=
ype=3D$(findmnt -T "$EXPORT" -n -o FSTYPE 2>/dev/null || true)=0A	case $fst=
ype in=0A	nfs|nfs4)=0A		echo "$EXPORT is an NFS mount ($fstype). Run the se=
rver half on the server." >&2=0A		exit 1=0A		;;=0A	esac=0A=0A	rm -f "$EXPOR=
T/$V3_GO" "$EXPORT/$V4_GO"=0A=0A	cat <<EOF=0AServer half ready. Export dire=
ctory: $EXPORT=0ALeave this running. On the client VM:=0A=0A  sudo $0 clien=
t${CLIENT_ARGS}=0A=0AEOF=0A=0A	echo "NFSv3: waiting for the client to prime=
 its access cache."=0A	wait_for_file "$EXPORT/$V3_GO" 120 || exit 1=0A	slee=
p "$SERVER_SETTLE"=0A	touch "$EXPORT/bump-v3-$$"=0A	echo "Created $EXPORT/b=
ump-v3-$$"=0A=0A	if [[ $mode =3D=3D v3 ]]; then=0A		echo "NFSv4.1 half skip=
ped."=0A		echo "Server half done."=0A		return 0=0A	fi=0A=0A	# A recall bloc=
ks a new grant of this directory for 30-60s, and a=0A	# stat of the export =
makes the grant's inode_trylock fail. Check=0A	# rarely. The client retries=
 until both of those clear.=0A	echo "NFSv4.1: waiting up to 90s for the cli=
ent to hold the delegation."=0A	local waited=3D0=0A	while [[ $waited -lt 90=
 ]]; do=0A		sleep 3=0A		waited=3D$((waited + 3))=0A		if [[ -e $EXPORT/$V4_G=
O ]]; then=0A			break=0A		fi=0A		if (( waited % 15 =3D=3D 0 )); then=0A			e=
cho "Still waiting (${waited}s). A previous recall blocks a new grant for u=
p to a minute."=0A		fi=0A	done=0A	if [[ ! -e $EXPORT/$V4_GO ]]; then=0A		ec=
ho "Timed out waiting for $EXPORT/$V4_GO." >&2=0A		exit 1=0A	fi=0A	echo "Br=
eaking the directory delegation. touch waits until the client returns it."=
=0A	touch "$EXPORT/recall-v4-$$"=0A	echo "Created $EXPORT/recall-v4-$$"=0A	=
echo "Server half done."=0A}=0A=0Amount_export() {=0A	local opts=3D$1=0A=0A=
	mkdir -p "$MNT"=0A	if mountpoint -q "$MNT"; then=0A		umount "$MNT" || umou=
nt -l "$MNT"=0A	fi=0A	echo "mount -t nfs -o $opts $SERVER:$EXPORT $MNT"=0A	=
mount -t nfs -o "$opts" "$SERVER:$EXPORT" "$MNT" || return 1=0A	findmnt -n =
"$MNT"=0A}=0A=0A# Ops count for GETATTR on the test mount. Empty if the mou=
nt is missing.=0Agetattr_count() {=0A	awk -v exportpath=3D"$EXPORT" '=0A		$=
1 =3D=3D "device" && index($2, exportpath) { hit =3D 1 }=0A		hit && $1 =3D=
=3D "GETATTR:" { print $2; exit }=0A	' /proc/self/mountstats=0A}=0A=0Aprint=
_log_from() {=0A	echo "--- dmesg NFS_D_TIME ---"=0A	if ! grep 'NFS_D_TIME:'=
; then=0A		echo "(no NFS_D_TIME lines. The client kernel is missing the pro=
be prints.)"=0A	fi=0A	echo "------------------------"=0A}=0A=0A# judge MODE=
 NAME LOGFILE. Exit 0 only when a read sees a d_time other=0A# than 0 with =
no store earlier in that dentry's life. 0 is the value=0A# ->d_init writes.=
 The log is a file because this program is passed on stdin.=0Ajudge() {=0A	=
python3 - "$1" "$2" "$3" <<'PY'=0Aimport sys=0A=0Amode, want, path =3D sys.=
argv[1:]=0Arows =3D []=0Afor line in open(path, errors=3D"replace"):=0A    =
if "NFS_D_TIME:" not in line:=0A        continue=0A    op =3D dent =3D nm =
=3D None=0A    toks =3D line.split()=0A    for i, t in enumerate(toks):=0A =
       if t =3D=3D "NFS_D_TIME:" and i + 1 < len(toks):=0A            op =
=3D toks[i + 1]=0A        elif t.startswith("dentry=3D"):=0A            den=
t =3D t.split("=3D", 1)[1]=0A        elif t.startswith("name=3D"):=0A      =
      nm =3D t.split("=3D", 1)[1]=0A    if op and dent:=0A        rows.appe=
nd((op, dent, nm, line.rstrip()))=0A=0Adef field(line, key):=0A    for t in=
 line.split():=0A        if t.startswith(key + "=3D"):=0A            return=
 t.split("=3D", 1)[1]=0A    return "?"=0A=0Adef is_zero(val):=0A    try:=0A=
        return int(val, 16) =3D=3D 0=0A    except ValueError:=0A        ret=
urn False=0A=0Adef life_before(i, dent):=0A    life =3D []=0A    for op, d,=
 nm, line in rows[:i]:=0A        if d !=3D dent:=0A            continue=0A =
       if op =3D=3D "release":=0A            life =3D []=0A        else:=0A=
            life.append(op)=0A    return life=0A=0Aif mode =3D=3D "v3":=0A =
   saw_zero =3D None=0A    for i, (op, dent, nm, line) in enumerate(rows):=
=0A        if op !=3D "skip-store" or nm !=3D want:=0A            continue=
=0A        if "store" in life_before(i, dent):=0A            continue=0A   =
     for op2, dent2, nm2, line2 in rows[i + 1:]:=0A            if dent2 !=
=3D dent:=0A                continue=0A            # release ends this dent=
ry. A later occupant of the same=0A            # pointer is a different lif=
e and must not be paired here.=0A            if op2 =3D=3D "release" or op2=
 =3D=3D "store":=0A                break=0A            if op2 !=3D "read-ve=
rify":=0A                continue=0A            val =3D field(line2, "d_tim=
e")=0A            if not is_zero(val):=0A                print("REPRODUCED =
v3: %s read unexpected d_time=3D%s "=0A                      "(skip-store, =
then read-verify, no store in that dentry's life)"=0A                      =
% (dent, val))=0A                sys.exit(0)=0A            saw_zero =3D (de=
nt, val)=0A            break=0A    if saw_zero:=0A        print("NOT REPROD=
UCED v3: %s read d_time=3D%s, the value ->d_init writes"=0A              % =
saw_zero)=0A        sys.exit(1)=0A    print("NOT REPRODUCED v3: no skip-sto=
re of %s followed by read-verify "=0A          "of a d_time that was never =
stored" % want)=0A    sys.exit(1)=0A=0Aif mode =3D=3D "v4":=0A    saw_zero =
=3D None=0A    saw_stored =3D None=0A    for i, (op, dent, nm, line) in enu=
merate(rows):=0A        if op !=3D "rmw" or nm !=3D "/":=0A            cont=
inue=0A        if "store" in life_before(i, dent):=0A            saw_stored=
 =3D dent=0A            continue=0A        val =3D field(line, "d_time")=0A=
        if not is_zero(val):=0A            print("REPRODUCED v4: rmw of mou=
nt root %s read unexpected d_time=3D%s "=0A                  "(no store in =
that dentry's life)"=0A                  % (dent, val))=0A            sys.e=
xit(0)=0A        saw_zero =3D (dent, val)=0A    if saw_zero:=0A        prin=
t("NOT REPRODUCED v4: rmw of mount root %s read d_time=3D%s, "=0A          =
    "the value ->d_init writes" % saw_zero)=0A        sys.exit(1)=0A    if =
saw_stored:=0A        print("NOT REPRODUCED v4: rmw of %s had a store earli=
er in its life" % saw_stored)=0A        sys.exit(1)=0A    print("NOT REPROD=
UCED v4: no rmw of the mount root (name=3D/)")=0A    sys.exit(1)=0A=0Aprint=
("internal error: unknown phase %s" % mode)=0Asys.exit(2)=0APY=0A}=0A=0Acli=
ent_v3() {=0A	local missing=3D"no-such-dtime-$$"=0A	local rc=3D0=0A	local l=
og=0A=0A	echo=0A	echo "=3D=3D=3D NFSv3: lookup stores nothing, revalidate r=
eads d_time =3D=3D=3D"=0A	mount_export "vers=3D3,sec=3Dsys" || return 1=0A	=
dmesg -C=0A=0A	python3 - "$MNT" "$V3_GO" "$missing" "$CLIENT_V3_WAIT" <<'PY=
' || return 1=0Aimport os, sys, time=0Amnt, go, missing, delay =3D sys.argv=
[1:]=0A# Prime and both lookups stay in this process so they share a login=
=0A# time. A second ssh session would miss the access cache, send ACCESS,=
=0A# and move the directory cookie before the lookup saved it.=0Aos.access(=
mnt, os.X_OK)=0Afd =3D os.open(os.path.join(mnt, go), os.O_CREAT | os.O_WRO=
NLY | os.O_EXCL, 0o644)=0Aos.close(fd)=0Atime.sleep(float(delay))=0Apath =
=3D os.path.join(mnt, missing)=0Afor _ in range(2):=0A    try:=0A        os=
=2Estat(path)=0A    except FileNotFoundError:=0A        pass=0APY=0A=0A	log=
=3D$(mktemp)=0A	dmesg >"$log"=0A	print_log_from <"$log"=0A	judge v3 "$missi=
ng" "$log" || rc=3D$?=0A	rm -f "$log"=0A	return "$rc"=0A}=0A=0Aclient_v4() =
{=0A	local rc=3D0=0A	local log=0A	local deadline=3D0=0A	local saw=3D0=0A	lo=
cal param=3D/sys/module/nfsv4/parameters/directory_delegations=0A=0A	echo=
=0A	echo "=3D=3D=3D NFSv4.1: delegation recall RMWs the mount root =3D=3D=
=3D"=0A	if [[ -r $param ]]; then=0A		echo "directory_delegations=3D$(cat "$=
param")"=0A	else=0A		echo "No $param (directory delegations may be compiled=
 out)."=0A	fi=0A=0A	# access() arms the request. The next stat is the GETAT=
TR that sends=0A	# GET_DIR_DELEGATION. A held directory delegation serves a=
 later stat=0A	# locally, so the GETATTR count stays put. actimeo=3D0 makes=
 a miss=0A	# obvious: the count would move. nfsd blocks a new grant for 30-=
60s=0A	# after a recall, so keep remounting until that clears.=0A	local att=
empt=3D0 held=3D0 before after=0A	local deadline=3D$(( $(date +%s) + 75 ))=
=0A	while [[ $(date +%s) -lt $deadline ]]; do=0A		attempt=3D$((attempt + 1)=
)=0A		mount_export "vers=3D4.1,sec=3Dsys,actimeo=3D0" || return 1=0A		# Dro=
p mount noise. The root dentry is allocated here and is=0A		# never passed =
to nfs_set_verifier, so a later rmw has no store.=0A		dmesg -C=0A		python3 =
-c 'import os,sys; os.access(sys.argv[1], os.R_OK); os.stat(sys.argv[1])' "=
$MNT" || return 1=0A		before=3D$(getattr_count)=0A		python3 -c 'import os,s=
ys; os.stat(sys.argv[1])' "$MNT" || return 1=0A		after=3D$(getattr_count)=
=0A		if [[ -n $before && $before =3D=3D "$after" ]]; then=0A			echo "Direct=
ory delegation is held (GETATTR stayed at $before) on attempt $attempt."=0A=
			held=3D1=0A			break=0A		fi=0A		echo "Directory delegation was not grante=
d (GETATTR $before -> $after), attempt $attempt."=0A		sleep 2=0A	done=0A	if=
 [[ $held -ne 1 ]]; then=0A		echo "Giving up on the directory delegation."=
=0A		return 1=0A	fi=0A=0A	python3 -c 'import os,sys; fd=3Dos.open(os.path.j=
oin(sys.argv[1], sys.argv[2]), os.O_CREAT|os.O_WRONLY|os.O_EXCL, 0o644); os=
=2Eclose(fd)' \=0A		"$MNT" "$V4_GO" || return 1=0A=0A	echo "Signaled the se=
rver. Waiting for its create to recall the delegation."=0A	deadline=3D$(( $=
(date +%s) + 30 ))=0A	saw=3D0=0A	while [[ $(date +%s) -lt $deadline ]]; do=
=0A		if dmesg | grep -q 'NFS_D_TIME: rmw .* name=3D/ '; then=0A			saw=3D1=
=0A			break=0A		fi=0A		sleep 0.2=0A	done=0A	if [[ $saw -eq 0 ]]; then=0A		e=
cho "No recall line after 30s. The server half may not be running." >&2=0A	=
fi=0A=0A	log=3D$(mktemp)=0A	dmesg >"$log"=0A	print_log_from <"$log" || true=
=0A	judge v4 / "$log" || rc=3D$?=0A	rm -f "$log"=0A	return "$rc"=0A}=0A=0Ac=
lient_main() {=0A	local mode=3D$1=0A=0A	if ! command -v python3 >/dev/null;=
 then=0A		echo "python3 is required on the client." >&2=0A		exit 1=0A	fi=0A=
=0A	local v3=3D0 v4=3D0=0A	client_v3 || v3=3D$?=0A	if [[ $mode =3D=3D v3 ]]=
; then=0A		echo=0A		if [[ $v3 -eq 0 ]]; then=0A			echo "NFSv3 repro hit."=
=0A		else=0A			echo "Done. v3 status=3D$v3 (0 means reproduced)."=0A			retu=
rn 1=0A		fi=0A		return 0=0A	fi=0A	client_v4 || v4=3D$?=0A=0A	echo=0A	if [[ =
$v3 -eq 0 && $v4 -eq 0 ]]; then=0A		echo "Both repros hit."=0A	else=0A		ech=
o "Done. v3 status=3D$v3 v4 status=3D$v4 (0 means reproduced)."=0A		return =
1=0A	fi=0A}=0A=0Aif [[ $# -gt 2 ]]; then=0A	usage >&2=0A	exit 1=0Afi=0A=0A#=
 Empty when both halves run, so the server's hints stay "client".=0ACLIENT_=
ARGS=3D""=0Acase "${2:-both}" in=0Aboth)=0A	;;=0Av3)=0A	CLIENT_ARGS=3D" v3"=
=0A	;;=0A*)=0A	echo "Unknown half: ${2}" >&2=0A	echo "Pass v3 to run only t=
he NFSv3 half, or omit it to run both." >&2=0A	usage >&2=0A	exit 1=0A	;;=0A=
esac=0A=0Acase "${1:-}" in=0Aserver)=0A	need_root server=0A	server_main "${=
2:-both}"=0A	;;=0Aclient)=0A	need_root client=0A	client_main "${2:-both}"=
=0A	;;=0A-h|--help|help)=0A	usage=0A	;;=0A*)=0A	usage >&2=0A	exit 1=0A	;;=
=0Aesac=0A
--efjcdu4fut5dkwqo--
