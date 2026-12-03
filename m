Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=U75h8uoJdn/lPk1c2i8ry6IyXVyR4qOYOVPH5Wyzb2D3kzgFKqTf8yWXUJvjwXV9CuUp
	 l7e/pSK/uX0mPgcQt+wDDO1zFX8NOjk/xaEtuHyB2DYITs4l+SEk6P0gQMz6BYiOKGkBg
	 8/5u9B5Y3eWwUY0cYplVYYeYETr/WWw2xA+Dwt4/sIuUgLcKT1oQEEy/LB4J89aF7EAlh
	 4QOY8byE7SG3uwLVyKnO3xyIya0AodDcraUpn7eR1KQvPdGCictNny3HAM7DRgrC6ucMW
	 4DPiQ+gLM9rI4SiPncwVKnUGZpaLziz262tHHdNBPMOzcEuoBrl7FuDxiZpiskWM93g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=v/WZFQm2NKgWrPy3gZ1Laly8vi+gOBDxI3v8iySBS+bW/qYgTQ5XOreObD56i5ourwlO
	 hN4OvaRdi6IohYlLmGzlCWxNJiI2Bw4PVGSEJ3Vd1FPSZStx+ZlaCi75QSggfOB9C8Zb6
	 YHmMfl3ca63wCVMgKOYf41J/9jnRAzRhcJefbWZoPz/yaDAY04Np0McUN+wQAFmxb8zHl
	 UBmzildeyj/TiL1dIIISw2xKVN9goIadbsNlFt9X2XR6kyvJtESJ0YZ++LXs38A5+eNpv
	 Al6jRHocrrzxLxqrNcFi2jqV5V6hVpSXxCcKmiYlhpp5ToMFkrt5CSD/DyJh+RURNPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41FB606A334
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so544874a12.0
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=MxV7tpPo40+amVuMRJBvT33h3PY2M6KXp3GTzG8+iuNB1XJc1FHlbECaDZBpJ/xXOH
         kN3/mT73cl76vQBvwLRT2vPZIkum1YmJPLyEtbXQajvzdpS53w6MYJ0H4mqGK6QfPFSV
         /gOLZCtK4XHFo7g3RqEBneQ7R6t2KiveDuSlBzr9EDVUqUi7Qa1w3XwhLQY/JTNq3Pan
         JkN2WXhxEO2F9PNMRTETsH7dJ6nwNoDdQ7N69t4ikNaWexOMc+z8X5xcwCmOAi1Fr1aN
         Czy7uvBpEwfbTqmFLoRfbFGzUjJqXiPMWGme3KlIks6L6nriBzUoHsvhmswXbw0PwUSs
         Nswg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=7cw+6zXEfhVpzvMiP9QFSs/YtDD7Z+iabcy+jWBHqaQ=;
        b=R3B7lIloqYXSSHvl24EO16lJ+fWNlV9Xe91a9XBK7sN3N8DoDOzoeocTTLzTg1P6pO
         i1SJgj8alombVZJuu7/kV2njxV0NqTOkglWwP0zeN27h7kCO5b2ciPFnKEmeOtwJ3LF3
         Zyi4ThmEDCyOTIt3jBvcP2M1Xb0h5M2o9tyfOinraS9Jv9pjwQWipdW5U402IhxGizbz
         6uKcHGN1DqYP/PMbpgm2R0JUI5Nj3j2QnGWIapi1QxkISx9y1xBQ7K+WyoCDtCvfIkQ9
         RN9Q3jc5dJ9LoWf/m8meXQ9UaXDlPPhjeI+S3GYdoszwmc1MFQGrCQ1fqVWv624JY3R6
         2d3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=2UOMggHOv7sGg3jPBnTzMWYxcFR3i/AdTcFl3hmGdktKQpMUaepNOT5PHHKypYUbEN
         4rDccPeZlyBoF2BM8e90ND/TvianuU1LE3D3EB4zt5utqEQcw5Xm1nHsnw1QwXCTXM/1
         W1Run5ks8I2/BgpRIeecIOM/3aM1pN6CGeGB/cqbfCtJsGFkD1aJMWd9h3WbX0+80rmT
         aYWzDmcUUjW653U5zTl7exFBmeJKMzx6/oZoFMMupyNMhv1SLmpvBTIBrwA5AcGrHcpG
         iTTeg8tEDZmVLEP3/xfKtTzYfMpgbLX667t8DWZ0XwTX5iZU6y3KLLHjOsCfR999KUXR
         0G9g==
X-Forwarded-Encrypted: i=1; AL+hErFgiMAoZDXSERhV4Lb09KqAGxw5nURyHjKU19Ao96SJuTAuLjo6ADHrHdJ3hCX576LzT0z5lmbXp5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aLl9GSw4UiOv46R2I1t5QmvFdNIsnC0fMTx9vANCKu4hqP29O
	EzIUCGFFKvIw47OhZscNIChi9x5C2rrf++EHvzcFa6tuj7aoGlWfe4p7Jstf7qv+Jz3ID0sFtSB
	Byx5flA04bLl10L/CHHgxt+8ytVapYAY=
X-Gm-Gg: AZFdTZfQkqIzNDD+YDHGfq+GtVGWrN2bS7LFIY8thFC2+uWJK473b4//g9Cot4xRuRa
	MZcHgFzsBrvVu3JSjbobHT/tSNRI085l8b7T6YEHywlPxMsem6V0jEZblCSeN2EI31Qny0AtKav
	jhKvD9zBgx8Jo2FIXjvlgvdjqCg0paommbjRTtN7NJDI+ea15s6TubxbhdryoYrAzdwie0x5SvM
	z2kTACrFDojaWd3kevhFSGZgpQ0sknE3PM7NwrItjMYVqmasL1qxuG/RbxC+XjXXst+28x4E1vt
	6mDbotz65CQiSKGaU5Hmt4SFuzb0pBZns3qDmIm5UWVc4ZpPh/HPNYVrttos3tqbDhnITp1AlMj
	ZPtz273GEEyk3mgjDXEr2CuVodauKE1UGetBc4qgRMQjXSrXSLtL/f+FEdTlFyI0ulWSfgA==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
