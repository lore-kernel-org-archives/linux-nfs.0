Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564964;
	b=yNNZEzScIg9RVGm/U/ox+MZE2J/w6PL56W1hv1PFq71pYHdjVQR5wjztL9ef4RHr792q
	 zx+D3oo0ReWacPM8c0j4KlvRfZUNpLs/wn02BkgHzdc3ZSlf1Co7t/ry1bEzWvscXMZ9l
	 oyoSK56GlQ2odxQxBdr1kzTf/RMHkrDIRLfXF5kmULfMKJ83H/qo65pNz8U9T/8+Uu1c6
	 4K0/CuAI1gv0pSbJent36AlP7BpqX00/pwj43do2KfFvGVwDmCyExSPKfjUt9gz8eGTz/
	 JHCQ2C+lDC5ZqcKu2vEFhBuBPBO9Mf2LY9LVePdEbhqTUi7Yn/nYTvzWRxUqRXNgazQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=w6j1+atwuXuO/hHX7E6OLH4sDGzh8OQS8IwcIumLRWWYhODisYKwk6DJ+SvbASlzv5wV
	 aqnrJyDXK07EEhNJxPMYluWtDHRLwH+udK4rmvlPnCd5HY0EXbsW0Xx88OFFRel+AzYWE
	 C489LIlNQsZC231ctpM+DGrD/4Z2wdWZhJOQwveAN184Oui8JfkZSAJXppmvMaFaKHQdB
	 Z3nEt3NiHPPFl/r5j09xpm6kP6FE7bjSqi46JTKfErFsh8MMuCiJI3kB6CFRCbmjgLbNZ
	 nwPdD3htaUyO4znlLrHFxEsNowhGK+nmxyBIU3w9muZLOjJW7OOJztvrhwIpb3LmGIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A322606A33E
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A322606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso3067848a12.3
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=oxRv5eUBpAEph6dFndly4dOZFvKDJdJjhsKGckhTJ62i/tl7rx9c7E4SPyIhPdtfPi
         AqevYB95ucM1rJryvHzxoR/DeZYgElIFH6lqd2SoWhMjykfhOoocVOYsZVd0ySxbhqGm
         e7OVdKbgcljq5jPXinWRV2MP47P9hjhQr4lGHHj7Ix7RsDTQlOzYliDInHbIKLUKOM1h
         mwNrkZ1OnwG9INvnR7qRb4DVeOTU53Ft1pNEgF7tzFMPxvf/7wvQv7rcY+vTCt77uDR5
         U02MQl21CXJqLO9mW1nBKcGQZp4dIF+o3Bi1K3GdRkarX9vVDDmrFEES0SeDVrkvW2tA
         BV+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=YYo3mNKNS0wCJlW7oHHASac6HOqevzCMItWKHOPhSm8=;
        b=Q/YUAozQZ9OUtLDGlSCDemiA72ud1L3J4/LAt2Nzav53/i4hm/VVXkOEbmMKVIr3yz
         lQOSN8nB02OJE+wpOMuEeFyGFNfuhDR/c7888UpvC1aCveVATrAFy8Id/Fy/i6aZoa+N
         pPSTE4F5e3UyH+FS2mkXJHvWYz2nXolnuT9Cld7A2CEgN/1Rc7SOjXTvpRecAsDI1Lnv
         gsm3yJoiHVe1QAjUdEQQVXBqWziyk3aFt5nvbpgBfXdDLbheQK0Cvb3DRgFog9wTkgde
         YLAjiUkNluZkyfITPNmMdCEk06ER1bEuzNWpdt8crBa+kSyyfcuvkQo1auD/vHmHdtWq
         JMJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=XT/gbG5WVn5jveuhEcoIsdYZjIqpJ5hM3OcxN87O7tMqOJF69krV44bwuE2BgPg9Yt
         lyQpm5UdVZw2pJatykG1INtVTujp+V/Xr7pqnytDE/soVDV2K6LBXfHF8nEmsRZBRIjr
         5CGpsSQkJCRCnLzrAQWIklifavLZxwdLEguoQp9qEork2uhdGcnUu87vNQvTwwcm6sqk
         lK2jSo7RmaVBTz7/+UydHSypEwtbieTgffPPDxoIxe3dVkX5BndpCQ/kt+GMhfbqCOJX
         XbddDFXPPNx8czARjXF6p0V+Dl2aN4VQnDCTjdAO36mRs1czNIQvX/33mMht8Gn4wHAS
         P4ow==
X-Forwarded-Encrypted: i=1; AL+hErHL7qcJ+jDK9XCfCO1z+gp0C9jIxxIo0P9t9IJSLf9rkyzPOkjNSvdqpy1lYJ0dvJjYdKP7GOxIMKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDEtBgkfkksH3im+L0v+3RVKWhtTstnkAVhXSm5IAFtoqd7LCr
	rsHkLP3uo8wlxhiiM5IeELI5jWDc4s5iMZDF7XYSYG8SZsIhm4+8TfFVI2KIUvVuVAurTL2+PYn
	frsOt4S+1qTC6Dwruf6XYwUg0XHR3juw=
X-Gm-Gg: AZFdTZd0Of8O43+ZGrWseDw9KQAnLbGeLWtFhXJJ2CBNmexPRRjpk8gZPBxJX05DqX2
	RZS1I9oUmVSn0x/fOHND0UbYrEN1tkqjhyuAFn40JhWPc9+OaT3JjDgTF2jnnFs2zZbqtWRtuiQ
	xBLDUYsn68l2xNMf5s0d/hkT4NK7wiHR8R+CZWCiqTrocSsfMqvR3UUrFAJe816bLYGVTZCgV7A
	2+RGEygnXQ6hbzaSyLRZUJsA6IuK1WF8DeGjYDufW8/q03DpiOfBQfdzGAM6GEYLwRNqZnrvEKf
	y7pChXbGViOh0XlNqVZWnkFztk1R5KFdh+ipPhOLHS9oHyYy9376NtcQSZm0jEA2Yfgm49/3TXl
	ChdaD1BAz3wmiP1jnJvt/QDJX7oe9JMBAPW9hwP5VH8BND8uI6lt6VvMtYt5h/2G3io1xNA==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
