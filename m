Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052308;
	b=OjfkiZVDT3JqS1Cnqt/+6KtgeqWBJSboB1lGoCjpS9/j/8SBGEqaM1hAgcMiWzZ7ymgn
	 XDDjPAFHiLKNkYvRwuyZ3sXleVfWUb/YEVUWxCJSRNYx9JI8J93VYpdDqv9JmoPeTZ+3+
	 hO59wuTrUHCUK6VK5oS9LvI8ik47bCty2ZyiHLmavPbAw7W0Tv2hkGnFJSNUn8edSJ69n
	 pSnT/znll/UAxxBLG3Ivagoum6+LVHQ31baKFvom+TRcGSDDl874rN6xsjgtPMxYQYneX
	 InT7FFNTZ365DNZZrtuT+GGw4jPrEW2j93betAku9uRwJ5LsV0bO2epNvYNyqo+haEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=4SJjnaBfBih4f45SwcrNe/X2ZJFn3/7+7O+weAv+jH3OBASVdq6n+JHRZ6eLcnHY5KA2
	 yyNg4SY6rt/ILFLBVHOSdYnr/mppmN98WAb6Mi2JdwVnR5nQ4pN9P4TsnuGYxi20Df/OT
	 AK8MtSAYQkIr3xiCxX34WBQhMhSWcnkhRJhUezm8uD+naAj4gIsRCc4EGNeHtj8jiFCQT
	 K0EIhlsjx6d8xLdvPf9DGFvsWbx52H9sWO3S2BwNE7FifHqVEsYCiUlOJdidRRGPG2BM8
	 FyBe+S2MM7Xu7Kti+3DvRLgNrdhk73i3fM74WHPgs8iqcmbqKjV2ZB7gToY7NQRaLyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E684E606A32C
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E684E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso9272712a12.3
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=asztmX6zT5gr3t6A4CtZo/Yp5kGOyBxnNgpQXleF6noLxCvqwiQCLxauGiEhlvHMT5
         00ExLvo8SPfE4CHvlTKVDKoNuSqre74kGqGHPPyjcrH351Abutab6FFgFqzqwjjSslx0
         iqahg/hNEaZW2duo8CAIfLQtg4CvqKdiAoyiOdV78WYYmVMDkekLnSWmJzkTEqEH2Ng0
         aFDW3gz8M3a6r6jWghtRthHmF2nBSH9Hlhe3dzKnYTXtHmpNA3nfeGQeZJvI7ntj8wU8
         YAgO1wyhiBNiiCPJXakHvIgjvXamCCk6e4zGBTPlIzBUPcEeGvX2S1J0IEwbcAIVScBT
         2QkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=gUPnEmLxCl2Xh1EtNu+bcklfNVqGK428oKHp+rzjhBI=;
        b=BQRKXKW77CYw+r3Gck4096Mc6MbSas2ZtHE5BSobLnZc/fRMXtEO1y4wsIo0Pp8nwm
         hXYtzNqneTFl8BYq34bSc/WIRDAwbe1165k2hsUj1bH+XW2i64gKn/Boscjs+yriKnqw
         DF2gD2oGVwKrI7P7Xq+GVqg/UOtL7Jyuze7VHgI0C6JS+ygMJ1btotEff9simPWLGkZH
         5gkV3o5gd13HrMSl60zbZepjUd6ZpL6sTLWX5qYj+wTJJ109rsMy5DJMPrJdydKFhA1C
         NFydsm186kNTTzOlwr9uvh8ajtvfVWFZihDt21jBeS4hfrOhijaBYYJRyq89hj4497cD
         UX+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=DX8oZgHGN313XWiPdNUEphlVcgXAHWMYRfnKEsJdKieBBzSTM1yFSR/GGheHPwS/xc
         NkNniHjj0wPnPEThAlwb/v1uphBqnY9WPp9lxRJaIs7EsADwytb88Wv5FKpwMyIlR81o
         F59f57X4Wc7nw28Mu/OhvezV0iVndVhuMkI+zj1NZrb4J3juzDLk6UE7KOC43kbNSV1d
         roVL0guS6qz4T4UL1PuM0Vpzl7ddkUIskiBaF7aYuZcEj4sBgYM7+2zsJcYakbgr7C1q
         UKx7S8Kc1Q5hTlFKSnPPrUG+C4C/XjDkwqcfq+qUWwu8oCytU8vRPY76CVDahC1HoB+m
         89YA==
X-Forwarded-Encrypted: i=1; AL+hErEFOeTBj47iVzwFc0MAZdlB8yQIkA/G7bwZxLVjPJaV4O4bV4cCokSYG5xvTWo76cTSLWDmW6x8lAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7uMVm/518aTjFfAu4XrEEaI67hcHL87+eQ6s1tAPisEAJXa6n
	yek2cudDK0ST49F/SQzTuH5TgEBlQamJtFlWh9CXLxTLMIluMNspBkoFVSssd7+9CH0RHUAO1MF
	JufxEEj7hrWND4QhvdvekBJPFw8VlR74=
X-Gm-Gg: AZFdTZf7s20/cznWhlfmeaqnhG5US4O1qs4++TvAV5w2OmsBvXvmcT8p/ZX/QmIKgUX
	yShkIcmER6Ao5kdCZ34Z2kWMRFnNj7SRrg5umcT9kjLg9mdryf5/kRiw1n14ptvUeMt+sZJKsfj
	qlDFzkVZrNp/FOa2S6eNXNtBxsCxc7Rvy2MBFF2lSn4uuJJ6D+rxhDPxXRVZPKLx9RWqx/Q0ryv
	IXqBp2MENJjJJYHt1RoZ/tbLeyyuHQEyedgipP9M3EM6mLlIKl4wKklJssmgLfITboHyAm7q4l2
	rCUB9LB5ZnTggKgb2uiolYpkZaZtdzDl1Ah3BM4bhViCJdEqASU41wigbjrSOONLVHpIcCZJ+vL
	n2dvddMvEILCbmxXwlMnPg1dI92vQgbjK/UeeEAq6AQj0aFE4tyMosQZvzYmyb8I2oM0t9y6LI4
	G9
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
