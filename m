Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006818;
	b=rBUL4zvCCxeplRwxomjTs4OGJIzhOyltxw2zz8bzAFcq8FpZCig4GrncS50s9RJBmlLm
	 qbGr5xJmzgWBpyKgU+3E8lv6se23Dn2WXZ4II6RacDY97hbZJbFuSXA4lPm6/+xSb5NNo
	 trjFdkVwB5hc0BIo5m5ZkbGCPnFUQzXVf6Fy/PRmhk6aD13Cfy1c6ApUUxTeeLdM0VNM6
	 SNivYbgutDpKTsQlWKPlAIOk/7/AlIuK0sDikhI9S+RztRdNAi8I8CmZBJiRklrVMYQHi
	 yzrFsEU9Ytwod99DzdqgnoIrmktJV2aHMlEQjXfI8NFRatddjjkEFF3xsvfrOmVzNCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
	b=ekJSOo4l8Hi3Oxm3bs2FZxGU1dA53Q5m0mzENXW1QXncwjAWBQrDZSI9cUWR5GgH+EsS
	 H0PBeyupepmgqjwHAZr216xy6SQaxTdIem9K2jKu5LpyIuuLIaoqsLGq5ARVQGyts6FAA
	 0qQnfg/+YfKbQ2lz/KCGFIeJ9qF2hZqxvmw34ibryAewafGaKxPX1mu+FVQp1D8fDmiVX
	 dPklpw8la08+BK5CGZBpA+3JL9OgO0jjeLpnKSLDCVjehd/RkRWhBLQqIgrEgHTxzAWdm
	 HlWc4UzewJIB0km4iMLbhZvAxtvRUfVSNTjYnXPg7sQAZDyZmWkrXal93ZjvbcCAESQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="ebMHJE/O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4D7606A31D
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 16:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ebMHJE/O
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1356394a12.1
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 08:33:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006816; cv=none;
        d=google.com; s=arc-20260327;
        b=KGb2uT6xaxGo/YwqHMte5C41baL7aLehzYQxLBqUgGtVriS038Qd1FPh9/HDs0X65Z
         ViKY/5pcEDq+4o7CMm3HhYwfTyGmNc4uRIqo18aTfaQ8OPgP2l10+reB0glPRanorurJ
         UW03Z4+NKt5Of5pdEsrntkvr9cWl8jNDbvfJfdLB6xjF+CGlcX2a2/6sz68/Q/z7wWlq
         qOB0aJYWQJbS1eTMKhv/Evblv3PeoBK9SbJbbInT9NS7/Du3VO2iYDFVfsJb5Hk0QX45
         2f72w2VjX610i7Q1AREpThAf4RQeKBwtbKqryKcQQ3/SFKSiD9I4Ki0tkA0+daUZt1L9
         8hOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
        fh=PvS1qWiWnaoTohlquEVcjnVuepE3Ii38itqP6N1ymzI=;
        b=oiCoURIpFTmuWUPLEoj6b7qdcGHIad5WTMIL7AHIAxi3KzXBzPYQmeNZKOa/4rbJpU
         GQS5ActA+G2xKgIBQnJr3qOjVcuUBX1uWP4vLQV4Ytw+KqXSlMGaW6KmtnNTBPn93Kvd
         uDUot8FxteofvWVxQfxv9tS+PaiHDkWmEtAPFlS9c9ed2no2/Jr8laL+9MBzHGqVld9c
         rM5LG1vzrArusCNaBxKCcLpb5O0x7ji1JU8juP5EfoM9v6jDkhqoCE5c2D4K4MP6Lx2W
         JAfi5rgJXcpNvFD0E5wL6y6uB9nl6z+Z8/1y3jgs2GIQmQcvVi1QI7rWLyoctrjtFOPx
         1Apw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1797006816; x=1797611616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
        b=ebMHJE/OnNB++wEK/niMBI3fcCT8nzV4OoMpvv5YMYEQg8zCqkQPbZqKXXxr77RcdM
         4aywQhU6E6W68Gbjx4K9TWdVb81aZTGdJrQrgGXrdIBzfjoGhiBizRj8hxXnJ9UDBLQp
         8/GoJC5shFKuCXDq4bcy4ayHaAmFT4QL5ZUfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006816; x=1797611616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
        b=isgOJWa+T7OadvPRPkV37sJDxexDzfNW2z9Ovh8MlXEZk7RSxvJnhtCnhDhOAUnWV0
         DZY4cVM5Sf9mUyo8crJwhQAMC6yLTUGvq2gNQO40CajVZPOZv7VYo1aNn5v7LLiiX5zY
         W2jcSHnLeslQdQ+2anL5idAzI6LlYm06Xp4D76Jan5yHuJrS/TtU1sVqrobzs9hjd1zv
         pLA4qgCied6tfZPK7V3KZedvxCCHus1U6dNGMNcdsQfL/kouhg9U46ICQk+ot8OONulP
         tFa3FsX0Ydj54aXdQpinJFEdBvIC/YqXgw8vPQvjOn8txlyUuQwWApTMpkBVpCg6oQwW
         V6mw==
X-Forwarded-Encrypted: i=1; AL+hErEQL9armAoObKt4M02N/0+mrrEx2khs2nObjouq//CtHK6ZT0dKjX/GBwE8IJjWdSRsZbP7M968zdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHcthVDkFYbZqY3QgKoEH7wILprVaFkOdxhgr2aQi+upJA42x2
	tLaB2/wD2IT/uHY1r0tLRWl3OXFZvBp4Ht+PtIBt6RGhnQJnHfWbWes/p8EXgr7K/KUnN/7YVot
	0TGBEKHjCn5f7FSSp0JHRgB6vdJ6+0y0HigE55MUJGQ==
X-Gm-Gg: AZFdTZfte8+gopPbG7f5E+pwI//bc4eINFJI5Qwt0FrvL9Qjef+Zb5pO87bUGq6hWmW
	ziSQRnyosYisKAgwIz9oZruuJGkTRFfhzYQoSas6vkEFaOylw3YpNtXMDX42RARVEp01QqDRXRO
	nmOxvSVVXBV2BFNWmSpthyO9MttxEfteKR6BiUiOxuKy0KL6x8NP8gweHrABII+IgBAWUqhTUkV
	ouVLK8vXtDmsEApDA6f0ZTBncaYSkIf9+Tpl+U6ROR146f2C88GHB1JQ6gzdXfOjJViYtrAt56K
	qULJuF1aCcMB+nWyT3xzhSqUIl4RStz2O2Ge1qFcY2m4RuFnLUuSKQztRv2+EdXbG/8CM1ByjAh
	cUkH1c61j920YkWoDdkq3LQH+v1sMM08S8wndYy2lpHK0jiVgZolB5fyhPtvpGQuQqd7/iVsWOy
	I3QvXQF0Ki1gT3kq6W5YlYwxx8rhInjOcZcSP/HPJm1tUmEhUlcAPCtts=
X-Received: by 2002:a05:6402:c88e:10b0:6ba:1355:1b3c with SMTP id
 4fb4d7f45d1cf-6c201bbfc5emr999801a12.16.1797006815613; Fri, 11 Dec 2026
 08:33:35 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207140553.2585663-1-piyus@iiitd.ac.in> <axwdhPJntuGvJayM@infradead.org>
In-Reply-To: <axwdhPJntuGvJayM@infradead.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Fri, 11 Dec 2026 22:03:25 +0530
X-Gm-Features: Aa3M54rwKgaWB914usmv6bn6-e0iTHYE04BSMnRHZGf889VlzPWtfuutMvdcC-s
Message-ID: <CADq=QSwBKTM0u2Bqi31p+N6_JtUwL7xN_Hov7vDhjPPLSBnQpQ@mail.gmail.com>
Subject: Re: [PATCH] pnfs/blocklayout: reject a negative SCSI designator length
To: Christoph Hellwig <hch@infradead.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review!  Trond already has that change queued in his
linux-next branch:

9d7306dda0ce ("NFS: blocklayout: reject oversized SCSI designators")

It makes designator_len a u32 and checks it against
sizeof(b->scsi.designator) before xdr_inline_decode().  It fixes the
same bug, so please drop this patch.

Thanks,
Piyus

On Fri, Dec 11, 2026 at 9:27=E2=80=AFPM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Mon, Dec 07, 2026 at 07:35:53PM +0530, Piyus Kedia wrote:
> > nfs4_block_decode_volume() stores the designator length of a SCSI volum=
e
> > from a GETDEVICEINFO reply in the int b->scsi.designator_len and checks
> > it against the 256-byte designator array only after xdr_inline_decode()=
.
> > 0xfffffffd to 0xffffffff are negative there: converted to size_t they
> > make xdr_inline_decode() round up to zero words and return the current
> > position, "designator_len > 256" is false, and memcpy() is called with
> > that negative length.  A server that offers the SCSI layout type and
> > returns such a length makes the first read of a file give:
> >
> >   BUG: KASAN: out-of-bounds in bl_alloc_deviceid_node+0x50e/0xd90
> >   Read of size 18446744073709551613 at addr ffff888042b18014 by task po=
c/9486
> >    nfs4_block_decode_volume (fs/nfs/blocklayout/dev.c:224)
> >    bl_alloc_deviceid_node (fs/nfs/blocklayout/dev.c:616)
> >    nfs4_find_get_deviceid (fs/nfs/pnfs_dev.c:217)
> >    bl_alloc_lseg (fs/nfs/blocklayout/blocklayout.c:698)
> >    pnfs_layout_process (fs/nfs/pnfs.c:2632)
> >    nfs4_proc_layoutget (fs/nfs/nfs4proc.c:9834)
> >
> > With CONFIG_FORTIFY_SOURCE the memcpy() also warns of a field-spanning
> > write of that size.
> >
> > Check the length, negative values included, against the size of the
> > array before decoding the designator.
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: d9186c039765 ("nfs/blocklayout: add SCSI layout support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > Tested with KASAN on d70570cf8003 (dev.c identical in mainline
> > c3500c5ef648 and next-20261204) with a local NFSv4.1 server offering th=
e
> > SCSI layout: lengths 0xfffffffd..0xffffffff hit this in 15 of 15 runs
> > before, none of 22 after; the volume is now rejected with -EIO, and the
> > client returns the layout and reads the file through the MDS, as it doe=
s
> > for a valid length naming no local disk.  Reproducer available on reque=
st.
> >
> >  fs/nfs/blocklayout/dev.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
> > index 00462e6affb1..2a3bf2bbca7d 100644
> > --- a/fs/nfs/blocklayout/dev.c
> > +++ b/fs/nfs/blocklayout/dev.c
> > @@ -216,11 +216,12 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, =
struct pnfs_block_volume *b)
> >               b->scsi.code_set =3D be32_to_cpup(p++);
> >               b->scsi.designator_type =3D be32_to_cpup(p++);
> >               b->scsi.designator_len =3D be32_to_cpup(p++);
> > +             if (b->scsi.designator_len < 0 ||
>
> For this we should just change the type for the designator_len field
> to unsigned.
>
> > +                 b->scsi.designator_len > sizeof(b->scsi.designator))
>
> This looks good.
>
