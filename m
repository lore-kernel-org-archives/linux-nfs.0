Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528199;
	b=gDDyYZ0yPn4p+V87rIQ/ARprZACpMoCtlmP2l6Ha8xU1MySI2T/eF9MELMC4kneN7a2n
	 E1B1X8g+FJ7Xy70zH694aWV9LB/T56qsEgRfL2GAud0HUBrjbn1ujO34VVpVqIpdsZjoJ
	 cJZqqqJsTzxNcNv/QIIHfgETm3AydFx+IAXJoIXq/QIYvWcnN4KySerpAF8HKVlMBWom3
	 poRmqPl++EsejaI4XuX38JOx7+2fu0BlgVAXgSZCzEMU3/bt/eBVaR4e0QkBynAvCzUAI
	 Q5zf9L1hFYhdbz7hm+xbvm7hE2miSdWlRnV9U+IPGQOvWdFcXKE7DmpmMIyrFvtdE1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
	b=luPd5uUQPgQFOdGOFURCR5EgxGmJUEGqH9Bdc35P9B9OGLiCgjnZ/pTkrKt68qJb/wtH
	 7eXKZ5g61Vmm7sFS6xPXsObv/0xigCp902RHPBBk6DpW+QHs/M3koGp0FwZZntnqfFbe0
	 cJZZdA0Gg3DTFV99umfqSYFyYV09FywowPO+Nbf6sYU2xfaY9Cp3u1tyunaN6OMHw6VlQ
	 EhgyigNYzg4pW8btI7Cb6p4kVJbE7unz1wu6Of16apxhw8saslAwf7665MbTHHC+iUiYb
	 bF4umYuyyEudpJgHrfMquCof7Eqm/nFxNjyZJRf+OyHyYtojXf7BC4VNgymUohvu3qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWJNezbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C43606A685
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 17:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C43606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWJNezbh
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso188930266b.1
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 09:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528197; cv=none;
        d=google.com; s=arc-20260327;
        b=aHwZW4gEz28mIGFB4ICPh4D9DVBTHAmeehYlQ0W9UbDELDccb36pB2Dq6HqlYBRmjj
         pMnQ4Ni+egYjF7oWT8Iyf2A545aN6GZOTNhjrEHtFn+cHJYf9RBwQ+9tzZFfGDZaalJU
         J72D2hFEW3uMAUkVpXSH8Hz21kCaCBTvTDAi810kXtxlko1x2vkEOLAdsErmhf3gdMRf
         C11/sjy3wT5sYKTkvHc5nT50P7HHkV74NVuuJ8xS/LkGv9WoVgitp5ICdOzOqKh4j7HU
         CfuZMPyEfCnUcUHbocVlNeA4pMzz0D2Mr682+S+O20d4bf3qL7b/RHfOBMJjtpSylTWl
         4jGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        fh=VrBLaDpdsJ18MS+Q026YyVKnb/nwIlcxB0HAow5A3gM=;
        b=GXeM28exPfYOPqqNUM5KevcZF3ZV45fNVSOybamNCp/j0YF0oc8fwHIojGxlgA/KQH
         +CyFF0WJFYx+0a56HIE4htreiXVzGEN8vVuTMxbyQFe+NDMS/r+8tc8NF1DSrtn143pu
         wL1eCWt4jqq+f+oeNcuAMMYjvoFN47DnDwpmkqjgWlRSCZNcKJdHmZ6tMbMcCnXgXpiq
         D7utAeIRwaBVwjVml05zrWmHS175xFA1w17Z2DuWoVJ0HuvGWpsvCbFVF+qtmda7xBWs
         n9yhWA0WlhYO0m99DIr01m+mbRoPdi6iRmj2olr206Vlz834eBfBbewhmh3/yozCFEHB
         awTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528197; x=1798132997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        b=iWJNezbh0Q0PvA8zA2noJUwYbn8mRu8pLxW+NzjK0gXePThvq/ml1BZ6YmoAHjbexI
         qSGms+OTKbc5nEdXKa8q6UyrjBVP0uQYXSY2A9DhpHeh/WSeAtl4bNM5mj//zivXWSDb
         v57JnT10AEbfdS22ZQlt8CDCIibk9EB/PCiqMI1AS8yvFXGwfhRuEfESY3kzH9LNpJ4G
         DoDnpNnIT6HdDPjnTdBBeZpBJkFhy6ilpFGnk+4z9Sd77uIFpIXxi2eemWrxEHcUYzGE
         GisJepWoUX9+W+kw0UQ+GYWCVRKmAI5iUxDUH54XYeLQ4Z8vrs3Hpv9iUDNzHr6mttu8
         hpXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528197; x=1798132997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        b=sPMQxKuu5XJqRxLPwxDFp4EeD1p7q9XMtC9+1Op336+xwYVjsoHjcpTyy2WoG/tKek
         xtCbtTZdPR5FDg6rW6b5E5E5qFlwFxZDQvgUKW8T0+AhnGEi0wuqiwlmCdlbyETwSd54
         T4zj2QrWZ4bqjGKvudkgLoPaI/r7/e61aikFkA4qTGzT9m0FOMhtvnuHJGhM688d2LVI
         OMY0QzA5Zu7hai5yq3sNTy4mq5o6V4vhcCb185WOKbnu3Wf8eKkaMTshp472RMn/lhhX
         1NjGY/ePcW7ySCh0w4t62eCroijTcHonEl88xbsxXqLF85hvsP7jRBE37TgfNm0x1Grm
         0sqA==
X-Forwarded-Encrypted: i=1; AL+hErGPcmPVR20/VpEltLn42UcaXjeNcVl0y7rEbmyZJZnYCxehHxylMqh+Nd3pDPV0mUE62rcW3spfBu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6d3x6SbAJuyWxD8XqNz2Ki+1yfeXf2tWM+jDbY1x+U6uAI4ZX
	BABMo75MfZBUj43gBnh9P1TbY5bOSmiN4yEbAPAMIn1WZRDDEx/SiCUQi3ZiVlQj/mfImOSbUVJ
	DxuyZ3WMQbfiWGVDaf77ru6wHn75tAvE=
X-Gm-Gg: AZFdTZcgW8fwl94205heeIJ1PM3eu2YPvSBtwRMCGdKQhXk92+3pvFBJ9hqy3avP9XC
	vfKyw3ZrKkLDDdmRQIjWq8mqHQ1m8eNJXBPCeqHav6qjxVtoo/KpQH4Y85YoGf7opIwoSuZD1S5
	yg4WrfbPR5fyvpoC/ZhVJF8Qd5K3YhHqb2TVD0lQ2YBkY48JV2tAWjiQADB4wWAWze/rEZI3TXi
	FboiQO2FXwWkAfEW9Ra2PaEfNKM59wonpEw5tC8Ey2l8sH8LNyFIWVqPJQ7YYZJ0nsYN+WhIvlq
	1UCGmYFE9/fn4uGd+zCVyfFkI3oNa21OpaPxoebEJDW0J0BMOs/z8EjaJtoE+fGvSPMAQykqwGL
	zwezjnR7qeoDQLHe/Ysx9ua2XjbBpnZJZ8uR7eVbMnF5qjm8IK6bMoP5EiesUsV61Wc4XNlXTLl
	QbF6Q=
X-Received: by 2002:a17:907:6b05:b0:c56:af30:98f1 with SMTP id
 a640c23a62f3a-c56af30994fmr177234066b.14.1797528196912; Thu, 17 Dec 2026
 09:23:16 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
 <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
In-Reply-To: <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:22:39 +0100
X-Gm-Features: Aa3M54o8MYEXXdCNmjKtWEDlDAj_wiFISJFag77vDPkmQznbyPKiAyZt8oTR-3Q
Message-ID: <CALWcw=FuF3h1dGqKZXmRU5QACzFxzTrt_9BjJdBhT3P66q7FCg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Chuck Lever <cel@kernel.org>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowra=
bbit.org> wrote:
> >>
> >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> >> > It might be more palatable to do this with export_operations instead=
 of
> >> > inode_operations. This mainly be of interest to nfsd anyway.
> >>
> >> Thank you for reading it. For these three patches on their own, I thin=
k
> >> you are right: nfsd is the only caller, and an export operation would =
do.
> >>
> >> I went with inode operations because of what I would like to send afte=
r
> >> this. One part has the VFS present system.nfs4_acl and its dacl and sa=
cl
> >> siblings from the same operations, so a local nfs4_getfacl sees what a
> >> client sees. The other has setattr_prepare() ask the filesystem, rathe=
r
> >> than the owner check, whether a chmod or chown is allowed when its ACL
> >> says so. AFS-style directory ACLs are the case I have in front of me:
> >> there a writer of the directory may chmod a file it does not own. Both
> >> need the inode, not the export.
> >>
> >> If you would rather keep it to nfsd until those are worth discussing, =
I
> >> can rework this round around export_operations.
> >>
> >> > Quite a few sashiko comments on this, fwiw. You should probably have=
 a
> >> > look.
> >>
> >> Thanks, I am going through them. Some are real, the ACL cache on the
> >> client in particular, and I will fix those before the next posting.
> >>
> >> > The main question I have is what your use case is. What are you
> >> > planning to do with this?
> >> >
> >> > Are you reexporting NFS from a 3rd party server with nfsd and want t=
o
> >> > pass through native v4 ACLs? Or are you doing this to get access to
> >> > native v4 acls with an out-of-tree filesystem like ZFS?
> >>
> >> The second. What I want is ZFS with its native ACLs exported by nfsd,
>
> A similar mechanism has already been proposed:
>
> https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel.o=
rg/
>
> And NAK'd:
>
> https://lore.kernel.org/linux-nfs/abAb8NYJECfXkRLg@infradead.org/
>
> I don't necessarily agree that Linux NFSD is better off without an NFSv4
> ACL bypass, but a NAK is a NAK.
>
>
> > Please add Linux NTFS here too.
>
> Please do not add NTFS. As far as I am aware, Windows ACLs are not
> compatible with NFSv4 ACLs. Adding NTFS here would make this mechanism
> more complex and wouldn't fix the ACL rewriting needed to make that
> work anyway.

NFSv4 ACLs are based on WinNT ACLs, with intentional compatibility in
both directions.
SAMBA even has a NFSv4 ACL module which does SID2nfs_owner and
nfs_owner2SID translation and then passes the ACL through.
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
