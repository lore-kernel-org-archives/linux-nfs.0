Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393152;
	b=pOUo4nCtcSjqiSVh762efsxlqaZ1FHcD0hyCx5WY/wzFoAuChuiTbtOJermKimdH0SeF
	 WQZfXLu97t++OhTeoACYiFg2KoEJ0K2Et7tqMP/VgU7QVYaTaM8Zx7tC7eFGSJdfHrPYr
	 an9Ybj64TXfgCjXipfA660hrrGYwy02XdpoHs5A4hTcAEfC2PI95RUPevorWnqgmsfIa3
	 GMsXZLxF18wkP9Intk8F/0o0O6Byd4TQBHOfAcy9AY5j1QKi6qyIvt1eU5VHLnoZU7URM
	 H22t6RqgtaRMzExC250WMWWDo0H1UJ3fGduiQvsU+9LucutBwZhQHBpeJDuDOedwjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
	b=gSIp6f6uyRnt2NnHmje2AG5iqbThoMLs+WSgrJNyYr4x+znzRJ6u1OMciDbzHvT53weF
	 vI5bGtjX/KFaNzO7mfjUReYMV7n3y2TNjsnU3ZoHs2I0ZxfkHm8qnslHtMY9ZmTrh+84S
	 jw2dMKMTSsYSyht8iUDzczIAIxAN7hIykcef8mXUTdEBYm2Oxbd9kKBGC/zUrW0nSV7rZ
	 3QVnJ0/vWZ+k8Q3z1EXWXyheP8lpn2o93nGu3g3TWwkqIW7itLbNfIzMAr1g0j0Tzzphn
	 pibl+JLePH2yRU5blVv+YHU//FNPTwrRl+K9+0xENLe+UwPYgz08DPb1x6XOzyRRo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LItddZzQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BED606A32C
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LItddZzQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a42b34e930so849534f8f.2
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 06:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393151; x=1796997951; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
        b=LItddZzQZsyAS46C1kpMkpniyHK11lxrVoYe2okhpSTQJFipsJp8Vxp898K6QB9OY8
         DewQgSp5dYKdPHqLNJooVJSYFbAECR8XzSs3Nc+MW+jRz1eukFa950mYp/x4hEC9nUI+
         lStXjh70Bry20YRLib7nH1T0iV1b0NrGPRbhvGZppPD/kV6HIa2TWDKvZOqjNZ5R/GGP
         A0p6Q4udTGnXxAZ319KTMCm2vQE98cWHXIFwOcfLtULjBGIL6md/6XvBmNqXbi/Wg0ok
         tUdZcViFDlu1Hbrvy3iuNKRVqLyOLRSCbsi4dPK+oBPAlYqfEd8H1HiMdaqoRFWRUpt1
         sAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393151; x=1796997951;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
        b=dXUTBMcG875nlY2hMZtKU/8f/LHplO58/+cJgoQV87BjmnC5Hu/ENjioMdY4wdxnYx
         krFwvae/8E0/IBWb4Zeggkwaevspnt++De+wdcX2XPXFRKU0gK121rmbnC3ywATIywz/
         3hmrlBIXX4OtHsnSF9+9KMZu0QFF019c/BT8+LjI9zwoon5/Mbn4IGEhKHLBnHRYkt2n
         mAzNoODi4myZFANl62Kfmsv7zoyiNw41CzAYfBnDNGlhrpSkYSAp2+/7iObHaIUN/ILD
         /LPsmOY383HO5c+3jf7ndVRapqjFxXjKjy222XdS4VWcH6Uge2Vm9DCwgjgSfZ1k+dAZ
         KrvQ==
X-Forwarded-Encrypted: i=1; AL+hErFlmNf2H6Cyu1rA+/gsN5Vp5BcPRQUjJG2f/0hefzaLIClqB58yUrZlE4bH+iItInVqOPyoVeHoEOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZiNMcQkbSw/+Y6HSdSgoo4Q5r2oIlKPfeF55GWrLO05mVRLL9
	QdFTHGHPkSq3D203PKps3iTcdR1D6vR4PJ5fItHg/osoTqK7A+dd3P1w
X-Gm-Gg: AZFdTZew93xS8PTOAH7r6pxGRmoqBsn3JkzM/WKs+1RyDCoE5PT/dQJOOQJajbJXvVR
	BxMfgjtCo4oN/ZYLYNh9ZpC2Czj1+b6yp2/jHd1AhGP1Ij+aJ6LiMcStPRaNr3sjVqVa/TopT9i
	jkNW8emUe6rlw4KZ9ZRVyqDcDdyn00PSSnYnCGcf0RHPVwBWjarLX9tFGLbDKDcD9NqepzEy7/7
	QJduxZ/hEFCgeftKMt5lHTvNZBxmnD697ohrD58jWa6SJNA/Ku5iQzqyfvmjw0erS++mau5OvJ0
	9WRwdNd2574mH0i5/vxXoEqw8vemCpk1+ikR1Ca99qyizJq51j4kjtrWHAvtPkljI1SfGBZoxoo
	OYRYMDU2/lHFtgUDwWuB1kge7Y8kKrv1Exryl1ddw4oP844fz13wThEM53TNRdNRABI99BvULgA
	ivRu9n8qC1o2V9fVxLSLRepdkF7aDQE2QkdLGgQnUF/Tc55xJoPMdFSAth6smLaJi/JozJfEyd6
	sNiKM4OrauqIPGM3Uq+Hz+zTip0+1J3l0tvukumALp1Y2mIk3t92QnpKp5BKUWzRvCv/JvDI+fF
	hwTedrfpNdfjkeE5TJy29HaH7E9yAbuSu5geFXRecoyxhKXY
X-Received: by 2002:a05:6000:1a8c:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4d1ea69e301mr4586671f8f.31.1796393150290;
        Fri, 04 Dec 2026 06:05:50 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm5951124f8f.22.2026.12.04.06.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:05:49 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 15:05:38 +0100
Message-Id: <DNC07ZA7HW2M.1DBPWZ3RCS4M1@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
 <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
 <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
In-Reply-To: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>

--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 10:18 AM CET, Amir Goldstein wrote:
> On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
>> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.c=
om> wrote:
>> ...
>> >>
>> >> We are talking past each other.
>> >>
>> >> I didn't mean to remove any INFORMATION that you included in your
>> >> docs, I just proposed a compact format for the same exact
>> >> information that was in two bloated tables inside one compat
>> >> table, so I ask again: what information is missing in the table
>> >> format that I proposed?
>> >>
>> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
>> >>
>> >> is a non converted old flag entry
>> >>
>> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>> >>
>> >> is a readonly converted flag
>> >>
>> >>> >   | ``BTIME``          | MRW | -  | Birth time.
>> >>
>> >> a masks only flag
>> >>
>> >> What information does it not describe that you want another table or =
more
>> >> columns to describe?
>> >
>> > Ah, I'm sorry, yeah I understand now, that makes sense.
>> > Basically it's "concept" "xflag support" "flag support" and if someone
>> > wants to see the actual macros they can just grep the concept string a=
nd
>> > find both, right?
>>
>> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>>
>> What do you think?
>>
>
> Awsome!
>
> Things to improve:

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> 1. The order (by bit order) makes no sense.
>    I suggest to order similar to your seconds table:
>    Start with BOTH, which are likely the most important,
>    followed by XFLAGS only, followed by FLAGS only.
>    Those are arguably the legacy least important and when
>    a legacy flag is converted to an XFLAGS it goes up the
>    list because it is obviously important.

Added the requirement to move the line up in the "Adding new flags"
section.

> 2. MRW: Read-write only with masks.
>    I know I suggested the name, but now it looks a bit like RMW...
>    It would read better as RWM (Read-Write only with Masks)
>    and would look better in the legend.
>    I am indecisive about the desired internal order in the table for
>    XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
>    being the last in the BOTH group, this order also happens to
>    place PROJID just below PROJINHERIT which is a nice outcome

I used RW/M since IMO RWM reads even more like RMW than MRW.

> 3. Some flags are implemented by a single filesystem, e.g. most of the
>    XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
>    ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
>    please do that consistently for all single-fs flags, so readers know
>    which flags are generic and which are fs-specific.

Added the (filesystem).

> 4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
>    attribute and has no place in this table.
>    The "Reserved for ext3/ext4" comments in uapi fs.h are historical
>    bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
>    JOURNAL_DATA are real attributes, describe what they mean.
>    EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Removed these.

Thanks,
koraynilay

> Thanks,
> Amir.



--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxLIswAKCRA0bnTtJTDo
OJtRAP9XbZjGAPFn5XGS5wRcIVm1Yl+wSwraGLxoKivpov7IFgD/UxDY/Z95lKUE
gToRcZylpsCkSPCvrzEHSOD4tSVgBQ0=
=xF7/
-----END PGP SIGNATURE-----

--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c--
