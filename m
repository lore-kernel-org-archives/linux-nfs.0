Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531344;
	b=lXfF6HVd0nBhStVlKF66AGuRQq4WEYgEQPViyjRHjODXWDT3d6IriDAK18bCmtPMs5Os
	 JHGhX9zp1TibucEA0k0w6Ohjdmzf3sqvb767eMl3EAcUUvRao/vexT5rkCg8YaUiHQLK/
	 UET2AhHgOtKX4rFZLqF45lGuYk7DpC8l/9zJT1ng8egPRDwxUYRlAder55WFd3o7kGvsG
	 JOfcrj5FDlmf9gVZLSbXuFWpd+eKLeFIm5UZdWr8a/SuFjFbyNd778RlviKriT9Xjazh9
	 TDy4u973prrEBOk8RvL0nV1FzdVXGdI4acgQhxvTOqp6PB0XOsH2+aWTpONF56vxTBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
	b=GjlVoEQWtRh1cBOF9jSNClreY2hOixOl7yK9yAY6Zfngo1v/cNn1Gmb3rwEMd6YRIWNH
	 2jh/d1RJ6zO6kvhHZEcayHfrngrdkZYeu0r/74ft6sr9/OcU4D4eCeE9YI7DGlRFd5Jov
	 y98cH4JhQ/lYFfE+UbqCO3g95GpFzYejgF9BiEYEHgSkbdhlWE+nZzRRlGVZlyBNnogC8
	 Q+dBlaJSmSJB++AXLVh8gWWbHXNNdfbS9uvHYQVoA3p2fhBUDN/KH/Ly8GNdCj9THmFER
	 ini0jImvMOM7f/S/DWP5KLK61qpo3WbjlEqMUDo71qmBL6yzn/s9wVexJUxeFoY+ipQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/KJKbpg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1FA606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 18:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/KJKbpg
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c9138f7edso115883585a.1
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 10:15:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531343; cv=none;
        d=google.com; s=arc-20260327;
        b=Ky8n5XfGWe8fwf6HL2FFI5MNiymeZFVqW+NWNjIXlAQ4eiQkge0bqIIsAxBx3KziYY
         Jmwv0HE4/eTKpeS38BLTPSg7Nu0GgrW1qv8n/DBmNCIha0Xb8ZLuLhrGwZK6GP/ynl3n
         C9eDNaJ+4Y0BLZG8XqQNNjVN6oRQylESqqcI6b/w5umcrk+e763Bdak8p+36Km09VrtF
         XYLjwunLYgi/9/vdUptt7zLTEsRi75Z4i64fvlhifetr/h4fQoj0iz1M8ckJFtpJTwWE
         W4uPcovdU/LpRRz8idZ0JF55Ki9RGd5daM8MwbeFbWvYMVlz0GBzDzlhJlywb3m+6Aeb
         lm1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        fh=VpzIX+6uyAp5wzbO9aVF2I6BOMpMmGF1dCho/hhHF+0=;
        b=EObeughhYPn2HFWuAE1T273u89Hjndaw8MeIgn9Cmz1VF2CK1O2r/so92Gia8lE5vP
         aCKa2uYPcjZN6BXaoklF9TvUwHC8POXUrJGrmm6Ys2ia5rP7pwimiP1igGYlJPR7QuNY
         Ee7LR1LObKKLyU1nxC1wpQgR5855jWTqu7VUmeC1PtCPXxU3AhFLLJ8LlvcyH1rUKbfS
         xpj+2Qi6Az//gkmVDowVVTx9LMJtEYwhh68bDqkq7d6Q0LvCGq984GIZmNAdPldgieZu
         Y6pyupu+afmqrv5p5pz6RhwLgNxzTwN6iRhpPq1dRVuWt+Wg9eRiCbkew9cKHDUDKV0Z
         FKZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531343; x=1798136143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        b=f/KJKbpgTRXgzKOlmSJuy6zqnlvqbddOg/+Wb5ufgS+fSGhUH3cSWDUJ5AYszVYhh1
         UhpBPTVoSBVlGVYzSB/mw5bxqiewL7abTpvtndWVaQbaASNRyhwYcVWazkJMdyYrTQdf
         dk9qyT2XFOoM+b/gH+4hn/+alwC8jXPnyUyEnUNA6DJ+zwJsDDdWRHCLdvG0U6CZrs7g
         WmfHftKx+4QOm82ETKN99cVH+qUVsX7aZkWnguC6maEEUDpwOnz1eTtxYr6MBSD+YCDm
         lTHF232EV1HC50YApYq9V9ObyyEGA9p3a5oZjJ4boHzCwbx9qryqogGiCWJ/IhmSFgS+
         EmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531343; x=1798136143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        b=XhqWl2b8RE46PGmIxYdxw5+TtBy7qnv8bHLV6vWjBqjUBHsKVEAU6mjm4z4LrWpDTN
         Zcc2PKJi69LOJZUjy+eBj8gbdJWJInAQfKEzdzbCKbSK9wlsKglaHTwXTTbR1Xc4kxlF
         pWO3Bd2nhGcT7sB/7BqJau6Ie8M2qs+pStR1C+M8t9IQI8Jw3zLFqHUwrMK7HK+GZ8jw
         Mdkx+MhKqtMtZSnL37Ep/2uwBIjIHg61kpi4v/wOGuasJF8y/HDpZEJY0OIZ5EoqrzGh
         JujdmGGEEI8U6oOL6I/4FWgbcfDou7xhWQ25FZPbfgaGs2mY56SGYoDJwokmhQO/2ray
         OAsQ==
X-Forwarded-Encrypted: i=1; AL+hErFP0TY2D+//zAbeYZiCVnU9aYYxqXaa+z9ZMb7KthHnMRyWSQ7XY1a6DE0zmKYAJepalS77nBvncb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJlwUWdZQYRUsYfLVFAuNxzroIt0Q2JqAhlvhyCYU+omEGtUnz
	gzoIGIEPxZO1m8EfDYBYvjlKKkK6X1OyEbTjz/W139xtrZlxUXquc7XjW45KX3izNM3lWAGM2qn
	3moI2EcbXgQkYjivSrnJSAKHFfiiZ/g9e5aNLS8I=
X-Gm-Gg: AZFdTZf2pzNGUr49g1zIYX9rQDP5T8PjLUIYmUPVckaarjgIK70C8W0zGFwBk8tGkyg
	I+hDmHpmSH21Zb134GSLBSysozvoPfkFeJFdFIdGDaaD9xDULIn06hySy/ysCVcgR1svGs/fd3W
	zgXegtUq5DHntUL86q3k7wYXCRB9kSOHoKYbxeCiCtbF6Re9FD6Vw4pGsp65In/l5Ozf6VujliY
	N+FMukrEh6BMcP59SqxJbXWXQaI7dLNDHdoxA+mu7kY0xNDAPpjF7mUA12xIP3AkEGcVyytfRDA
	UumNmXeGS8EQfRs5YDJRYjZjRtNGdRnyCEWzyFZO/mirCxK7x5Dg4iQ088jz8pWmS1Lx4uUKoY0
	OZliAFkM7mpB2wTgkcTLrC7UOLeiSjj3mfqlpMK03hu1YjZ0ZOgF314CqHOGuk8d3gtMYSjSQ98
	yplHTuvaDbZz4c
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id
 af79cd13be357-94f126c86a9mr371193985a.65.1797531342726; Thu, 17 Dec 2026
 10:15:42 -0800 (PST)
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
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com> <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
In-Reply-To: <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
Reply-To: mjnowen@gmail.com
From: Mike Owen <mjnowen@gmail.com>
Date: Thu, 17 Dec 2026 18:15:31 +0000
X-Gm-Features: Aa3M54r7Z47bRLexUhtxAYRf7JxmvOIHO3K_8LOWDLbuRiGYrN-r3Co5NjM9NS8
Message-ID: <CADFF-zc6WX=xjb1QkzNsJ8UvjmZE+M0zVpH-Ex0KE7sB9hpdRQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Cc: Chuck Lever <cel@kernel.org>, Showta Ishizaki <zakinko@snowrabbit.org>, 
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
	Tom Talpey <tom@talpey.com>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>Are you reexporting NFS from a 3rd party server with nfsd and want to
pass through native v4 ACLs? Or are you doing this to get access to
native v4 acls with an out-of-tree filesystem like ZFS?

FWIW, pass-through native v4 ACLs working in the re-export use-case
would be awesome to see!

On Thu, 17 Dec 2026 at 17:48, Takeshi Nishimura
<takeshi.nishimura.linux@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrot=
e:
> >
> >
> >
> > On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snow=
rabbit.org> wrote:
> > >>
> > >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> > >> > It might be more palatable to do this with export_operations inste=
ad of
> > >> > inode_operations. This mainly be of interest to nfsd anyway.
> > >>
> > >> Thank you for reading it. For these three patches on their own, I th=
ink
> > >> you are right: nfsd is the only caller, and an export operation woul=
d do.
> > >>
> > >> I went with inode operations because of what I would like to send af=
ter
> > >> this. One part has the VFS present system.nfs4_acl and its dacl and =
sacl
> > >> siblings from the same operations, so a local nfs4_getfacl sees what=
 a
> > >> client sees. The other has setattr_prepare() ask the filesystem, rat=
her
> > >> than the owner check, whether a chmod or chown is allowed when its A=
CL
> > >> says so. AFS-style directory ACLs are the case I have in front of me=
:
> > >> there a writer of the directory may chmod a file it does not own. Bo=
th
> > >> need the inode, not the export.
> > >>
> > >> If you would rather keep it to nfsd until those are worth discussing=
, I
> > >> can rework this round around export_operations.
> > >>
> > >> > Quite a few sashiko comments on this, fwiw. You should probably ha=
ve a
> > >> > look.
> > >>
> > >> Thanks, I am going through them. Some are real, the ACL cache on the
> > >> client in particular, and I will fix those before the next posting.
> > >>
> > >> > The main question I have is what your use case is. What are you
> > >> > planning to do with this?
> > >> >
> > >> > Are you reexporting NFS from a 3rd party server with nfsd and want=
 to
> > >> > pass through native v4 ACLs? Or are you doing this to get access t=
o
> > >> > native v4 acls with an out-of-tree filesystem like ZFS?
> > >>
> > >> The second. What I want is ZFS with its native ACLs exported by nfsd=
,
> >
> > A similar mechanism has already been proposed:
> >
> > https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel=
.org/
> >
> > And NAK'd:
>
> Which mechanism, or API, would you recommend to implement NFSv4 ACL
> access from nfsd to a Linux filesystem then?
> --
> Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
> Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
>
