Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.209.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347154;
	b=PvMyzeCt98qgVfCB7qIWLmVUiVc6zB9Z5SjhgnsVMBIvo+pn3/Zf3w80wYwBZ3vj0igd
	 YklguRaLXTuLsybFMNINvHxdORggz7Jq21IaIUzgcmzrCdpSrnaElNSX97rYzokrggh3f
	 HQjhp4Tv58+I3Daw8tpTABGcBjfYAeABy+65yUXh0SmwuWORjXDZgEFKNakt4EWs2CkCs
	 pdStM+85fX/obYET98mK6HV5HNx0NKrRe+L9f+VbzvIpcD+gfO3y0tUxIr5wNFqJaXZJ5
	 bsA0s6Z3u1rjakkgW8alRe8scPRK1FFWZizDoes0d+b2R9VBILbh1Bty6pBlKZWfGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347154;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Duck-Share:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Received:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Received:MIME-Version:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=AwlXB2wiYYHbvlb6nS9Uz4stE7mm8IpbtMKjRquVIs0=;
	b=mBjVDOUy+qKUXSMpWAwCOhWX9ufamUVtvff4kwKYbhoGr6esqRMsdUL6LdDQMzWOUxqS
	 f/+QQXG+xATh7S1NrxcPRpwva7bT99QSedOM5TirLjdDHDWMc6Ifl1CoINnO6uHpeuWwr
	 n9JUJz8Z+AhbP6ffU8xwFtcxibmmUmqhzRrbNTzT4MF6WVZqmqOIRZr08fTyRDGLN3p+y
	 45SLHXYJxJiUiTnAWu5DJKs2omhVAnwoTAKvS3Tyfkx063GMl5DzBpCUOzIOuRqec1AcY
	 Q92+dgQkuvEtmZxc53tw5479QbzA2Lj9XBrMggm6GiynNluWzPiBPYSLLmoTiRRoBbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nrubsig.org;
	spf=fail smtp.mailfrom=nrubsig.org;
	dkim=pass header.d=nrubsig.org header.i=@nrubsig.org header.a=rsa-sha256 header.s=dreamhost header.b=y0aV5X2X;
	arc=none smtp.remote-ip=23.83.209.14
Received: from bee.birch.relay.mailchannels.net (bee.birch.relay.mailchannels.net [23.83.209.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA84606A321
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA84606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nrubsig.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nrubsig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nrubsig.org header.i=@nrubsig.org header.a=rsa-sha256 header.s=dreamhost header.b=y0aV5X2X
X-Sender-Id: dreamhost|x-authsender|gisburn@nrubsig.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id B4562943765
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:05:45 +0000 (UTC)
Received: from pdx1-sub0-mail-a227.dreamhost.com (trex-green-6.trex.outbound.svc.cluster.local [100.100.223.231])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 726D194375E
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:05:45 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|gisburn@nrubsig.org
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|gisburn@nrubsig.org
X-MailChannels-Auth-Id: dreamhost
X-Duck-Share: 42c925131709ce66_1797347145514_832022445
X-MC-Loop-Signature: 1797347145514:3664996701
X-MC-Ingress-Time: 1797347145513
Received: from pdx1-sub0-mail-a227.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.223.231 (trex/8.0.2);
	Tue, 15 Dec 2026 15:05:45 +0000
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: gisburn@nrubsig.org)
	by pdx1-sub0-mail-a227.dreamhost.com (Postfix) with ESMTPSA id 4jpgN84b4Vz1k4
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 07:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nrubsig.org;
	s=dreamhost; t=1797347144;
	bh=AwlXB2wiYYHbvlb6nS9Uz4stE7mm8IpbtMKjRquVIs0=;
	h=From:Date:Subject:To:Content-Type;
	b=y0aV5X2XGdqi+9WkP9Ahm6488Cvv3Rl15ddiOnLCtwoez8bTD9Xq5kSKrshHtLREm
	 UHL5L0jAyBEdVFaPmn9/OGo3rfF0sYG2MgNMdFtySJmHoZo830lt22bV8yqA9IIrvn
	 h90tgrujuOPrC9qM/UftG5NGoj4Zi3cHuKZeXK6qajFCcdYWPWa8N9VUJBRUmqUqSs
	 ymgAZv/vdawPnPmfEE3bZJjsBVl58vXYEb7l8sX0z8lPhjzLdq43QgLJVebaMClAb8
	 sIO1pnumXGJamG4lNYfQZzuYGkFmMeHofc9zwxgPTEW7MM5jKAkpe5hF7BNlN90Mio
	 4s6d/z+peCK7A==
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so622201f8f.3
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 07:05:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESJezZX/oz5lsQ0wLtGbbesKS2A87pxUxPcA0ZYrvR2hWrDCRwfzLKK9qFpjk21nWw6D8VC3y6PCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG10KvT/VIjAO5/iPjUONBR3Um2ItQXuN6Bk3sA9aGZfjlHf6/4
	U7s2uhbidUiff/hxzy8bw6zd1oZwAgvm2PrMaDmOZebCHD28jvx7AJusOvJzA0wIQGsQEgsltlJ
	Z1VzMyUzwkSxy09i1mNecBadkBB+ob0c=
X-Received: by 2002:a05:6000:2409:b0:4b7:80c1:11bd with SMTP id
 ffacd0b85a97d-4e924e3e033mr4568828f8f.35.1797347143434; Tue, 15 Dec 2026
 07:05:43 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Roland Mainz <roland.mainz@nrubsig.org>
Date: Tue, 15 Dec 2026 16:05:04 +0100
X-Gmail-Original-Message-ID: <CAKAoaQkpA+UKqAUAFAB6gRYZ7NCFLjYGmtpQhKzwDfGZsyXHAg@mail.gmail.com>
X-Gm-Features: Aa3M54rRDRiiWYc50eEaQ2mu_iZwVgy90HC9Les3B4ejqPtk204flCmHI3rqZv0
Message-ID: <CAKAoaQkpA+UKqAUAFAB6gRYZ7NCFLjYGmtpQhKzwDfGZsyXHAg@mail.gmail.com>
Subject: [BUG] Linux nfsd returns |NFS4ERR_OP_ILLEGAL| on trailing |GETATTR|
 after multi-page sec=krb5p WRITE (RRC=28) ...
To: ms-nfs41-client-devel@lists.sourceforge.net, 
	Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi!

----

While working the Fermilab+Pasteur bug reports related to "sec=krb5p"
support in ms-nfs41-client (Windows NFSv4.2 client using Win32 SSPI
API/Kerberos AES-256), I ran into a reproducible issue on Linux nfsd
where a multi-page WRITE + GETATTR compound using
the "sec=krb5p" security flavour writes all data properly, and then
fails operation 4 (|OP_GETATTR|) with |NFS4ERR_OP_ILLEGAL|:

**** Server environment:
---- snip ----
# uname -a
Linux debnfskrb5001 7.3.4+deb13-amd64 #1 SMP PREEMPT_DYNAMIC Debian
7.3.4-1~bpo13+1 (2026-11-15) x86_64 GNU/Linux
---- snip ----
This is the current Debian Trixie "backports" kernel, but I also saw
exactly the same behaviour earlier on Debian 13's Linux
6.12.105+deb13-amd64 kernel ...

**** What happens:
When ms-nfs41-client performs a synchronous write (|DATA_SYNC4|), it
sends a 4-op NFSv4.2 COMPOUND (tag "write"):
1. |OP_SEQUENCE|
2. |OP_PUTFH| (48-byte FH)
3. |OP_WRITE| (|offset|=0, |stable|=|DATA_SYNC4|, length 65536; also
seen with length 4726)
4. |OP_GETATTR| (2-word attribute mask)

Win32 SSPI AES-256-CTS-HMAC-SHA1-96 emits RFC 4121 |KRB_TOKEN_CFX_WRAP|
tokens with |RRC|=28 (0x001c) and |EC|=0. For a 64 KiB write:
---- snip ----
Frame 214 (Client -> Server, 3 reassembled TCP segments = 65864 bytes):
  GSS-Wrap Length: 65764 (65704 bytes plaintext + 60 bytes AES-256
wrap overhead)
  krb5_blob header: 0504 06 ff 0000 001c 00000000619838d9
    TOK_ID=0x0504, Flags=0x06 (AcceptorSubkey|Sealed), EC=0, RRC=28
  Network File System, Ops(4): SEQUENCE, PUTFH, WRITE, GETATTR

Frame 216 (Server -> Client, 228 bytes TCP payload):
  GSS-Wrap Length: 168 (RRC=0, EC=0)
  Network File System, Ops(4): SEQUENCE PUTFH WRITE ILLEGAL(NFS4ERR_OP_ILLEGAL)
    Status: NFS4ERR_OP_ILLEGAL (10044)
    Tag: write
    Operations (count: 4)
        Opcode: SEQUENCE (53)
        Opcode: PUTFH (22)
        Opcode: WRITE (38)
        Opcode: ILLEGAL (10044)
            Status: NFS4ERR_OP_ILLEGAL (10044)
---- snip ----

Wireshark decrypts Frame 214 cleanly using the session subkey and
decodes all 4 operations, including |OP_GETATTR| and its attribute
masks, without errors.

A few observations that narrow this down:
1. "sec=krb5i" works fine with the exact same compound layout and client code.
Writing ~6.6 MiB with "seq 1000000" (~105 consecutive 64 KiB WRITE +
GETATTR compounds) succeeds completely on krb5i, whereas krb5p aborts
right after the first 64 KiB write:
---- snip ----
$ seq 1000000 >s1000000_i.txt   # on sec=krb5i mount --> OK
$ seq 1000000 >s1000000_p.txt   # on sec=krb5p mount --> fails after 64 KiB
$ ls -l s1000000_*
-rw-r--r-- 1 Unix_User+197608 Unix_Group+197121 6888896 15. Dez 15:27
s1000000_i.txt
-rw-r--r-- 1 Unix_User+197608 Unix_Group+197121   65536 15. Dez 15:27
s1000000_p.txt
$ diff -u s1000000_i.txt s1000000_p.txt | head
--- s1000000_i.txt      2026-12-15 15:27:07.883305600 +0100
+++ s1000000_p.txt      2026-12-15 15:27:46.389845600 +0100
@@ -12771,987230 +12771,4 @@
 12771
 12772
 12773
-12774
-12775
-12776
-12777
---- snip ----
All 65536 bytes written to "s1000000_p.txt" match "s1000000_i.txt"
byte-for-byte, so nfsd decrypted, un-rotated, HMAC-verified, and wrote
the full 64 KiB payload accurately before mis-decoding op 4.

2. It occurs for both unaligned (4726 bytes, 4726 % 4 == 2) and
aligned (65536 bytes, 65536 % 4 == 0) payloads, so XDR opaque padding
does not appear to be the trigger.

3. Smaller single-page krb5p compounds (< |PAGE_SIZE|, still with
RRC|=28) work fine (|OP_OPEN|, |OP_LOOKUP|, metadata operations, etc).
The problem only appears once the krb5p request spans |head[0]| and
|pages[]| and has another operation (|OP_GETATTR|) trailing
|OP_WRITE|.

It looks like after |gss_krb5_unwrap_v2()| rotates and decrypts a
multi-page |xdr_buf|, shifts |head[0]|, and trims the tail, advancing
the XDR stream past |nfsd4_decode_write()| leaves the cursor
misaligned for the trailing |OP_GETATTR|, so |nfsd4_decode_compound()|
reads garbage as the next opcode and replies with
|NFS4ERR_OP_ILLEGAL|.

Is this a known issue with |gss_krb5_unwrap_v2()| or
|nfsd4_decode_write()| when |RRC| != 0, or when an operation follows a
multi-page krb5p |OP_WRITE|? I can provide the pcapng capture (with
keytab/subkey) or server tracepoint logs if helpful.

----

Bye,
Roland

P.S.: Similar issues have been observed in the past (GETATTR after
WRITE failure with sec=krb5p) with other commercial NFSv4/NFSv4.1
clients, like NFS Exceed
-- 
  __ .  . __
 (o.\ \/ /.o) roland.mainz@nrubsig.org
  \__\/\/__/  MPEG specialist, C&&JAVA&&Sun&&Unix programmer
  /O /==\ O\  TEL +49 641 3992797
 (;O/ \/ \O;)
