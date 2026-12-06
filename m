Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565895;
	b=ubnETx676R54RCMHJ4VDU54mwbWxX1NSv+tNHfQwmthXqJixQOlA/hCI2Ra30ndx80jC
	 agL0Y5AQlg5jD6AZckFN0jzbAKKGvziQcpb9Z5rIK4eeSvv5DkzlahrRWny7aX72bQpQ+
	 CmrmejNzRFyanawq9HA11SKZo88VK1DGo5DjSdfTg4vmnEL5mTS2ml4VZ9y5tjHE4FQB4
	 ZP3fytJUMsjSP3Z0eoNS7K+usTrUkNYviVr0X/a3Ca2DxeKMqj9ajnIUjI/ueHUnofGHS
	 dA1tKRfgw6Kb/I3DiMIeItPe1hoeAnwlRBg2h8ZvEhlyejo4IkNfRz3Ta8dAP12ChyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
	b=s/x4tPt4p6gIc2EbgJ8zMHyvwJSl5CyGl3tuSVKwe+0N6wOvc8VyStcGHXvEu1UyXiIR
	 HmVo+fN+UIqS8QBmOpvvz7s8AgNzK6jjV4Eo12KJ+gPwOPV1ANjPbSj/O3vRnRQyLHZMx
	 P+iHRp2NtibiWl8TnO3Y711c/aqmRA6n36mZtKRdfVbhn6Vj58wYbfQB7mG0NMSAFYvf9
	 XHCn7QDw1iQYexVjgp1WPM3DI/hJ0oW4mPOCdueQFKM8rSWQsCbkpHqlJaWAQViu6en1r
	 LsV7KzyT/BQ1M9w4UblPLtS7/tb+B3GyxNzvEok0ORJ+gnUZ+QRHMldSAzcoYo0Parw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E610606A32F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E610606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5639225a12.0
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 06:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565893; cv=none;
        d=google.com; s=arc-20260327;
        b=sbA37XZQMGp0w7ZE0WVxlYsvKKdwRHML1o5jBM/JS5FlyaWq6ypbwPwGwutMOnHFrU
         QK3wmGA57czZKvasNmRxuykuA/igEKhT3IppDNbvEfQSEn3dr9ogZJVHl9HG5+WfyRBp
         wcxZHsF8jydKkCBEGl3l5DyJpLp1VCiXHsGXDQKmFkNlFfO3TnbfGM3FiqE8gYSNVftX
         jcVbjwkleuZCNi2P5F3AXetIlVbNSebFQTl8ntltBymoV4lFWin9AClm3ULL5dp8Dmxs
         D2dqp60O+qkz665Fhlozep+GlqoU5hZ34ktPyKjQz9KrJccK0VK35T3K6eWXEykcySSQ
         JRKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        fh=OhtXnvObxvHXvQyRsgO8LWKyB+bhy8EZSkIWYIPNNpg=;
        b=fTFyaWNRw3iPk5UfuTXBbJqs7AfHN1py8/tm4cmYYnIzNAIaWRr8RetyZu3uiT2PX/
         oetja+EgWUhnBczihdsSV6no4+qSBDUVg2l5V6jmJOiGgDmfNlIwzSjBiBOX9MaumdYF
         4ZJazTOE0muUx66+Xqiw2u42gEnz6P4Gq/6rSSXSQ5cSjjnkWPPOnq/P0YOokpO8GJqt
         3QGzPA1NkJxCfpAbviS9vaFLDjhLE5FaPQzL3sMKl88xRXJ1ZEmRKe4/615ThrBbsLr6
         TLRCiTxUyN12tzMihxUJQceC0M71P4xH9D/iL2lQ9IHCbUFIPTunVbsgF0SAk/URO8TV
         z93g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565893; x=1797170693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=jcOJoDoNaV7yF5pmNjKpTdREgDj2YTTym/GI6IuSm1w1cz+6z9Qdmnxugd87bGzypr
         v/Lhl21HliliWxv08V6thZbprxENT7vy8aRboHuS3xDCNt5NZ0IgWxHMLT1rmvVrgVO6
         eHN0MMA8HHVrVfBdP/zJ/GN+p0+D2ZARmLoE92NCnoSh50qfIDveGXFLanmUtUflzO/P
         PzLYA1Hg57KjhnOFwGl0m+AyLszXW6IzraXX9lDDAQ7PDe/h1Ig+RxSjme5o86MbhagZ
         C3SkrH/903fHoDunrenSYa49pz65GlGbOVDWIvToJNQTvStx2C9uNA9c4MpGPUUClhml
         F1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565893; x=1797170693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=oW5FVFq5oYhEZYdwNGmNTmVllH14NvU+KRM5h+GzpXQpD7gTPB0r2uEHhHwJ7E+61m
         rH/TcZCwQ4yV2F+irHmoN94wvE1wnQGS5Scz3zIw0YJFxXcFUll4FOtnyixFrcLLG+2b
         3aQUcXy6AOuvgIU35slK3neZkCmY8AJsr+V5pmEIEGbRY8/N9DTCbGT4gMcOxaab1G/p
         cOsDe/cp8VvM7ZItdMTHGXmX53YC+7qMIuz4uv0gzc+02qGhTdwUQD2wuw4SptD424sT
         P2Zz+2ueTY+somE9lhLUT6YjWTTb0RpG/WHVFzpOVNN1gsMFhyDd4ZQhFwFKMKhvNriA
         YXUA==
X-Forwarded-Encrypted: i=1; AL+hErHw/PtwgSUbfRwubXS8VfzwZAsK6D0+nAOP8GNYgC18XNwgMiueAESHbyPhfhNjqs81uUAt+2iKBY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBjigFo0Csl/gBnmdgm4QbSo5PJbDTKOLzS4BJVeISOun7cKtJ
	BqE08XgpQ9gL2AnB/cH8/lvPdNLzDxz4/iAx2XTGdIhZnYqPkoXN+c44K3AscKPmaEX2U2Q08co
	eQSexOaD1zdSHiHJuYu6U7EZM+/d6/U4=
X-Gm-Gg: AZFdTZese3mPQ6UND6gbqQh1wwSpqnZRHf4h7IohrjEPhA1IfJzu2PQs1e2N4ERQzKL
	ESbiH2uszFaSqv6UXZoi8CFcxocCIf62Cdbm5gSI8E/i/745i9L1CKxqlXJ7yGXkocA5uhbvkI6
	LK4XZ6PQzVBdnqgjJ9eX6o79EI66VFOzWchys2PYWEK667s4010+HCyN0d1/c/Ed89BPgEZFvSr
	1I2/SQLql69FXJloOigYhoGvsyrC9D6k143Uguut4N0MGfAvuwrXymJqpl5zWw81IXUwNS/HNQv
	EGPWKeMemqswRy8MHtFS28RIxrxHC7dx+BuF0IDomsxZD3vd2SeFDTzMvzZbKHA47SRgG/l+RXy
	2B3ms/9QTNminMJVcJUUTWaXnWR5bDaaD+tARfi/txGQmeox3Ycpf+ox01lrF6vN0qFxgZg==
X-Received: by 2002:a05:6402:5686:b0:6bc:9126:d63e with SMTP id
 4fb4d7f45d1cf-6bc9c6c675bmr4550767a12.19.1796565893196; Sun, 06 Dec 2026
 06:04:53 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com> <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
In-Reply-To: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:04:41 +0100
X-Gm-Features: Aa3M54pXVPYByQ1o2DFIiv63lkfI5bFmzc8l7VnoBRmHMXU0A-9WdFw2q-noWKQ
Message-ID: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> In preparation for the addition of masks to the fileattr API, switch
> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> >> xflags and refactor project ID value check to be cleaner.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
> >>  1 file changed, 20 insertions(+), 10 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index 77e2f1bc22ad..c1a0272f1a83 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32=
 flags)
> >>  }
> >>  EXPORT_SYMBOL(fileattr_fill_flags);
> >>
> >> +static u32 xflags_to_flags(u32 xflags)
> >> +{
> >> +       struct file_kattr tmp =3D {};
> >> +
> >> +       fileattr_fill_xflags(&tmp, xflags);
> >> +       return tmp.flags;
> >> +}
> >> +
> >>  /**
> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
> >>   * @dentry:    the object to retrieve from
> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FS=
XATTR_MASK;
> >>         int err;
> >>
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >
> > Why is this needed?
> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> > VFS in all paths,
> Right,
> > including the masks conversions,
> > and fscrypt only cares about a newly set CASEFOLD flag.
> > I think this hunk can be dropped and xflags_to_flags() can be introduce=
d
> > in the patch that first needs it.
>
> but wouldn't it be better to keep it for consistency, since from now on
> set_prepare should only handle xflags, and not rely on the assumption
> that flags is kept up to date?
>
> Though since right now it is kept up to date in all paths, we would just
> need to be careful in later patches and wait until fscrypt_prepare_setfla=
gs
> is switched to xflags (?).
>

I think it need to be switched to xlags with signature and name change
as we discussed in v2, but for now, I think it is a bit of an overkill, so
a simple TODO: comment will do and no need for the xflags_to_flags().

Thanks,
Amir.
