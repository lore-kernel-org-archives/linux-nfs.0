Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527119;
	b=wacBXhoFKkU90AT2XpzRXc8/0FbWqG0HlOY93T2x1AtvZRpjgD5BtBXmztRPPYlKAnEC
	 Gcx1fyvDyxRxb6hlHjn9XxLskYPgJxhGHsJ7tMK97lyNbJY7qUO7zTwRbikXPkbO7d0Yb
	 yO6OMmoKd3uhgQsSWAaPKPyOowhYg5hvo/FKHUAhdxvmW55R4USGiT+MdOYyY8N8UqAvI
	 hYqNgOy6y/uxlXwKpJT3mQPmItA6f7AZPIlcqbU/6DWhOlHpd3J6rNAGVfv7NSq+nJDcQ
	 Qm9BW0imamtjNDCxa2tJw+nohMfaXLEBiZEkD6tpLtDKkhW6p573wbfWx9sriYOKHWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
	b=MKm4RsP4EyrHrPzwZMe+j5SRTmLaYpcEcI4dAQH+55BY5nh3zIvBZKyc5ukbFQkRxWve
	 lX6aAlWYaM/WqK9b0j/ACkGa2ULrff3wKrqcrg7nuD3fCLnIZnNvklmlGJoIqcHEl/l5V
	 y9306Kv7hTEsK9oKke1czVukoAQLrwNhiDzko4BP5KN1b3qs4X7CNQgixvmwIHqXzXXlC
	 v8FTncX+NbWmD85GoAWhBWYwvXc5fnqFz1JprUhXrOxYS2o02X4JJat8MfYRkPtZ1F9Ro
	 TyamYmIEjGxE7XPmFLS7lJkSq7ZbDhyFSudywRvIoGj8Rhuscg45d8MK5spNDm8FYOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh5iyWMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48855606A683
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 17:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48855606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh5iyWMm
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56ac34384bso111737466b.0
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 09:05:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527118; cv=none;
        d=google.com; s=arc-20260327;
        b=eqDMXEQPVVSYv3gBtipIZmFCxqXG9FDP0Dnvz20BCzrHzd1ewdQU1egYuCtGST9fxV
         HVzhwv1FaFv52HVzItsEck3nHU9vdDA+ZBJlqrkv5XRsGfhqdbNwNeJX57dsFXoUSKWN
         7W2wph5hDtyHrnM2uMq1g0UG9LFYsyx4LN39MHt6Y6Cn5hEbtnD00WVaT2Yb9N10YNpT
         wIkOOpwA4m+VWNom3tEAEZqc+ZbHA89PqmiIpH2oy7lAat6PA4hJbQmfjK4brg3kU1Cg
         v7QEYru7+AnF7upYoIhOLzNrpnwMK32XcxpRTtjHzDnMpMQrEfXWakSzsKUVDf+I7TAt
         N0xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        fh=/LFdeBA/P3znTpCsDo8Ql7RXu22NdhliQFwVbvwIbXA=;
        b=XEE19KzDlMEE4/vT6F8367Sbp7vipfWmf8j4nxZyX6IMHdv9KBUXM2M+ZxAZ2/qwU9
         Lqt27SNjIOymRqajfTXI5rLsFZcyFU1FXdpYcTU9Ib4bbnDy0RA+1+QaTlH6I+VrKMxN
         raHXjAQK6pJl12yMo4CqyBMck32vq+VeGorT6FdeSkfea0Siuft556elxoY9mM+WGCBR
         5BpsjngbDLTs53MuqLsREUp2Eq/uiE2s9/MHhFYxxvkees1nb9Qz1kOQdhqUM8ryapZ6
         vFkgiYJIzLZCIiOSzBwPIqrBEMNVXktwYhZlnJgVLIWO1h2BaTltgQmHJMX4Qu6daolN
         eEaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527118; x=1798131918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        b=Gh5iyWMmkINvi/fWs2dGH9z2UOryfYopDsIPBNgtJQ72KrQ8CB6yUDVvSBJBtanBga
         lzNgpQ4ugotr6p4bBtyBSlRsBPGp89wXjV3QqKMHhJok+jsnRDJvw5aWZsjUvxGVR3p3
         VsFGbGj+MXCUYLvbVQiCFTx4Jor9WFOUXNRlnd36dgbSlIPfncOCoXE6N9QeG9MUMcek
         ucZmhA23HfP2ZZm6QFiYlXoSj1wf2MlDBGPdDXCFVDF3D6Kb4so03tK78TUXPQrxO369
         HQqzoCB1HnPf3rHp+TTL4yJx9hlylcVYuBEnau26r7hAEv5GegMPZzg/bGhm+nXthIWm
         LX3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527118; x=1798131918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        b=aUbsg5SwImBXjK4EceWEWcYSAN2pNlIWSb0hYQ/CCNPj0yDRGZkCD++Vxq5ZDIp4m1
         ovr1zBbUiZfZRDhSf2eS/qSLZeRWcvC+8W/mSoqZoRBVreREn9exsf7/ZgHpVRV5dZ+4
         NMQQKDWyvdwYE66/X2GXNI+lWWz5OELC9FXqOugoAagoM5BL+3pFLsPSzfdTnzK9pAkm
         t8eJwmHbA2QIFRzgvSE5NMbjrH9cRCitfgr6ltMOPQbl9/BiYFTlaidonoYTuBPogYCH
         cpVSeuwkxdCJl9qYh+WrxicyGR1QeHsDVyS4PLs9gs63AwhqX+PfpGOtac4QOzkzNLRW
         yKog==
X-Forwarded-Encrypted: i=1; AL+hErGLK93+9d+FOIx4BWznLZGyanj9ok2qwBRvWXTv/Zd87E36Y+lGkXE9XlrBlfD3MdaikcnosAMeqoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl2snE7k/Hjil1nQ/qn4sMIM4LXGTVlunTE07RO6i5pld7wQ1C
	RV7qNi3XyUxgS/FXWBH38tk0LMrZc1p5rjiiwN9ssHyn+iyMyCLB5x8Wsep+91rPQxVCWIr3kEA
	ANsCtTQ4xd6CVrC0hJ3lVIUUg5D/nhEE=
X-Gm-Gg: AZFdTZdwt02euvfbLAMJW7cMZI+j8VQnWZGwU9gm5IQaQNjvnOd4osXTCQWXRMle9Zi
	osCjjfJw6aL+gL8iJtWdkKZUqtCJXrL3jGSpUkALaUZCeevtL8NgW/2VY+Ecm1sXL9NkuPqft3L
	QHpIxhn0TpuHCI8K8z/9Elvfy0XPVOGRsaSZ12T2QpO8WKXdTtlB2I+sdjGT4Gk4vY7U8uyr7HO
	ajWdvJ7MAcvOkmCSk+RwpuiY26KBRcbYh2dT2tDevN/AKPfciEOoQZ613q9dRO54xBOGUs/SGjG
	U70alE1enVQJdhV0MAj5pnagfq8MJbXBeWVoxgi8JfwW5ro6d14hFJfRuTMckiKv2ycm6cxgRm4
	jXI8aDoj7++Mke/hrGIIy4rJ0YFQ8YkUeN5b7krgeeVsyWdaQCzY0Khagwg==
X-Received: by 2002:a17:907:3f9a:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c56a35bce43mr190464966b.19.1797527117491; Thu, 17 Dec 2026
 09:05:17 -0800 (PST)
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
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org> <20261218-acl-reply-jlayton-1@snowrabbit.org>
In-Reply-To: <20261218-acl-reply-jlayton-1@snowrabbit.org>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:04:40 +0100
X-Gm-Features: Aa3M54qUYnHsKp5urXVEdPojQVWoGB_2COVfylXCBZ6r6OcnxbkrxTixb-DNU-Q
Message-ID: <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, cel@kernel.org, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, trondmy@kernel.org, 
	anna@kernel.org, agruenba@redhat.com, bfields@fieldses.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowrabbit=
.org> wrote:
>
> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> > It might be more palatable to do this with export_operations instead of
> > inode_operations. This mainly be of interest to nfsd anyway.
>
> Thank you for reading it. For these three patches on their own, I think
> you are right: nfsd is the only caller, and an export operation would do.
>
> I went with inode operations because of what I would like to send after
> this. One part has the VFS present system.nfs4_acl and its dacl and sacl
> siblings from the same operations, so a local nfs4_getfacl sees what a
> client sees. The other has setattr_prepare() ask the filesystem, rather
> than the owner check, whether a chmod or chown is allowed when its ACL
> says so. AFS-style directory ACLs are the case I have in front of me:
> there a writer of the directory may chmod a file it does not own. Both
> need the inode, not the export.
>
> If you would rather keep it to nfsd until those are worth discussing, I
> can rework this round around export_operations.
>
> > Quite a few sashiko comments on this, fwiw. You should probably have a
> > look.
>
> Thanks, I am going through them. Some are real, the ACL cache on the
> client in particular, and I will fix those before the next posting.
>
> > The main question I have is what your use case is. What are you
> > planning to do with this?
> >
> > Are you reexporting NFS from a 3rd party server with nfsd and want to
> > pass through native v4 ACLs? Or are you doing this to get access to
> > native v4 acls with an out-of-tree filesystem like ZFS?
>
> The second. What I want is ZFS with its native ACLs exported by nfsd,

Please add Linux NTFS here too. NTFS has WinNT ACLs, which are like
NFSv4/ZFS ACLs, and direct 1:1 ACL access would be preferable. The
POSIX-draft ACLs to WinNT ACLs API always ruin them.
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
