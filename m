Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825370;
	b=NTLCJ+ljHguDzUbg4kKzVdBLojLVjBFGqM8kv763pgV3mYS/kQRjsPk0OalYVC7AsjXV
	 VoF22Qh+batuB1lX+msN0cWcWyz96tiyURvaRSFWlqpfL76VBRFDqjs1kkH00V/FAgiVt
	 TOvIpQKA8l0bY3CxVd1uzl+gLvo/aUzBfgWfOxc+RsUKesJh7VJsJ8H5bnXKA8KSBSWFp
	 hVWj1b5H53IrJiY9BjdqsyKYq/uz2jSsQmIr8L+Egq2Rq3W9BianMDQP8P4Pv3Uz5D3hX
	 DrwAY8TjR6xBGDN/n7lH/DY/OZipZSPQEBu36ld2EK9gDAPe5r03CqjCvW2vvoqAP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=MTpFGYT5N1WpRFD2FBapzobyuXjLhOxIxu7hrmvjxF0=;
	b=WMA87M9o24v+dyITULqwcHZDOM2Y5G9Kj3Ce9r99hT58oY8cl1XS9McagGHrX30NtCuB
	 aVCeOqVdKzI1Feik98zmoYI25/YpMJeYEvna5Ey78CslcR7ZVTKLmCCC9YatuD6U7QhNG
	 sg55ll/86gi2B0BnMk0j6uRWIGPgjuGoo4L0JxA/1KaIYEm1luTsNiYtpDtQ1RK640u5+
	 qkfTKQxH2wHp02u28rSfClQNEdMrd4eMNIJzxLY6CGG7YXJDkeYTzj+qUwqWxYrbjNrqS
	 f4qeXpQrvEvE2iZUPRk6jOx8UXqzCkaIsx7bX6xu/OdDrPdlnOFxzT8NFn1ICBeUJxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kL5qfC2n;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EFA606A31F
	for <linux-nfs@vger.kernel.org>; Fri,  1 Jan 2027 17:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kL5qfC2n
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso34838355e9.0
        for <linux-nfs@vger.kernel.org>; Fri, 01 Jan 2027 09:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825368; x=1799430168; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MTpFGYT5N1WpRFD2FBapzobyuXjLhOxIxu7hrmvjxF0=;
        b=kL5qfC2nQexyGm2O4kG+X5BfzqaLf/S+3Kp7lN/J+mIIaWXQex8axDUU/VvLYgXW1P
         ZAEBpfo5m3DtDl594u7lZ72YZjsjIf8MI4baKogjNzTOgynBVC/g2VH1SYi+EB5SIlWs
         3mH58geDJwE5Td3NgCJzTuBWN7lolT2e858AbU2BjqjSPO1vv8BHxVau2Yx8ivFogOgW
         56iFdI/4BpHWr6EvvKBuZAe8R8kV53/7rccsyMc01Mjw9/MG8XCYYi6w2aOYkE7CGlZg
         TthjbYADaRYxDVhgAC9kgN42f4xNgIN+6s1NP7l1ah8QOsUu3CcZbPClG6Z4ygpkDpZs
         4qYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825368; x=1799430168;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTpFGYT5N1WpRFD2FBapzobyuXjLhOxIxu7hrmvjxF0=;
        b=jSt1yMpSxoCW3mhOqhwe+jHleaCvoftli++NRtsTewTBT+hzOxKoiMPl9ZKEwZSo2j
         Fs67cUkle5eF9gBUhgf28V26OXcd6kY4lYQhRazmToNc0LrFHkUW/0chNkKvs/7qtjG+
         n/xCZTiVVsJhbu0raK4J0qxjDTSIas+If5NFPGgigF55XgU4WzzKLJaSBthdQ0+RMbQK
         FQ8WRF1Q9qLFAsHClFOXRaQBefqAZzyXmGHDowM8JF3qeNsLr+93RCIRMV7Y+Hkyf5I+
         UEnR/djMN7PxZEtBwQqZYRmjCMF4C2mdQT3bJCvD3v3FCwDOr8d6r+ulzJPzT5rUqZF4
         Ormg==
X-Forwarded-Encrypted: i=1; AL+hErHo3ODNBft85pBk/2nmgKKG6L8GIU+sSTzir+mLh2ojejI+Pl2QJFEFcsGZlnYCQs/ldVMjGEUs+TE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBnyjFPmVOLw6y2BFzvQhbQ+knrg1SolvvPmYq/WLGMJoR6cuf
	xuW8H9QxtdqN1XhBsHlKTNaD4cQaBeNBq03zq4QUYVrkBe5y7Kum00B+
X-Gm-Gg: AZFdTZe9gXyZSvLKemSAtKUqKVg8A6qCDz+uyJrHX+qXkOAzSC8pugTiIhyEAf6/jlu
	nsuhAbqwLXktYf/VIqLHmxGJjWXiQ/AmhmdDTR2Crz70+4EWWJsJRZsLT2KYiEZ8vdkg4XbCgc9
	dUx2cSNjL/LGj/NhdLRMvsvaOGxm8WjlAHu85f/KAmTKIhYlKzC/GvqPj/Hsx2/UvVXdgIifBbe
	LAhc7qWnQs3/RKN2UZnCTRtJFV0C1QjVu2lsYmQf7I242/qz5mo5RC/prI48stR2egh4+MP+c1t
	6P2MA9+GvcotzvC3YGoQk4DrX+10aPjg+9Ea/kcS2zxjwoBj2ytThjwXwoHXyS6+8mgHrA7JyXW
	50DodRHkU/j2f+m5iMwVWyvXmDKhjq+mkD1yBoVefrU0+X6rIJSwYMcYF5tidEO+ppga3UMOOsQ
	XPhzbTVbLo/tJ45NzL28e5hXYR0MKgCzpwpPvRTC9WtlzXclzGuXRn3CSFPfURhfBju1OJekewI
	jyoRqGSBbYynCvCgxG0etXhEJTAvhqazx/Ee8ESSwEAkhXxIBSa5AZfyXE9fSA5ii9v50hmRR2+
	S4D4VXav7BqkwwYwvHYL3CVvelDV6CA1h5ZRm59e6OkjCpmfGwwX/vQ+za8slcosshDwWcDQNKY
	=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr564535975e9.22.1798825368298;
        Fri, 01 Jan 2027 09:42:48 -0800 (PST)
Received: from smtpclient.apple ([149.71.7.112])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1040933235e9.4.2027.01.01.09.42.47
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 01 Jan 2027 09:42:47 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: nfs: use i_size to decide EOF for direct reads
From: Mark Klarzynski <mark.klarzynski@gmail.com>
In-Reply-To: <KL1PR0302MB5202FCD4F8E5876259770EA88622A@KL1PR0302MB5202.apcprd03.prod.outlook.com>
Date: Fri, 1 Jan 2027 17:42:37 +0000
Cc: Trond Myklebust <trondmy@kernel.org>,
 Anna Schumaker <anna@kernel.org>,
 "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <EE92BADD-EB10-430B-BE9B-94A6A695CB2A@gmail.com>
References: <KL1PR0302MB5202FCD4F8E5876259770EA88622A@KL1PR0302MB5202.apcprd03.prod.outlook.com>
To: Quan Quan6 Wang <wangquan6@lenovo.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Quan,

I came across the same issue with O_DIRECT reads of sparse files using =
striped pNFS Flex Files layouts with NFSv3 data servers and had also =
been working on a patch.

As a result, I already have a test rig set up to reproduce this, along =
with a number of test cases covering reads within and across holes and =
around EOF, using both pread() and native AIO.  I also have server-side =
support for UNCACHEABLE_FILE_DATA (attribute 87), so I'd be interested =
in testing this with that enabled too, given that the client can select =
O_DIRECT without the application explicitly requesting it.

I'd be happy to run these against your patch and share the results in =
the NY if that would be helpful to the group.



During testing I also came across a separate issue involving a pending =
LAYOUTCOMMIT following a truncate, which can cause the file to be =
extended again. I have a reproducer and a draft patch for that too, =
which I was planning to share separately.


Thanks,


Mark
NetApp

> On 28 Dec 2026, at 07:39, Quan Quan6 Wang <wangquan6@lenovo.com> =
wrote:
>=20
> =46rom 9d796c463bafd456cb992c954c7ca2477035d8a3 Mon Sep 17 00:00:00 =
2001
> From: wangquan6 mailto:wangquan6@lenovo.com
> Date: Mon, 28 Dec 2026 05:53:03 +0000
> Subject: [PATCH] nfs: use i_size to decide EOF for direct reads
>=20
> Buffered NFS reads determine EOF from i_size in filemap_read(): a =
short
> read or an EOF flagged by a data server is handled as a hole and
> zero-filled as long as the offset is below the client's view of the
> file size (RFC 8881 section 13.10).
>=20
> O_DIRECT reads only trust the eof flag of the READ reply, so a pNFS =
data
> server whose backing file lags behind the metadata server's i_size =
makes
> the direct read return 0 (EOF) early, e.g. a 20K sparse file is =
reported
> as 4K when read with bs=3D4096 iflag=3Ddirect.
>=20
> Make nfs_direct_read_completion() apply the same i_size based rule:
> when a data server reply reports EOF below i_size, treat the missing
> bytes as a hole, zero-fill the user buffer, count the bytes up to =
i_size
> as read and do not truncate the request.
>=20
> Also make nfs_readpage_result() use hdr->mds_offset instead of
> hdr->args.offset so that good_bytes is computed in file offset space:
> pNFS layout drivers may have translated args.offset to a data server
> offset (dense file layout).
> ---
> fs/nfs/direct.c | 46 ++++++++++++++++++++++++++++++++++++++++++++--
> fs/nfs/read.c   |  7 ++++++-
> 2 files changed, 50 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
> index 48d8971..1060147 100644
> --- a/fs/nfs/direct.c
> +++ b/fs/nfs/direct.c
> @@ -277,6 +277,11 @@ static void nfs_direct_read_completion(struct =
nfs_pgio_header *hdr)
> {
> unsigned long bytes =3D 0;
> struct nfs_direct_req *dreq =3D hdr->dreq;
> + struct inode *inode =3D dreq->inode;
> + unsigned int data_end =3D hdr->good_bytes;
> + loff_t isize =3D i_size_read(inode);
> + bool hole =3D false;
> + struct nfs_page *req;
>=20
> spin_lock(&dreq->lock);
> if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
> @@ -284,15 +289,52 @@ static void nfs_direct_read_completion(struct =
nfs_pgio_header *hdr)
> goto out_put;
> }
>=20
> + /*
> + * A pNFS data server may report EOF for a range that is still inside
> + * the client's view of the file size (RFC 8881 section 13.10).  Just
> + * like the buffered read path, use i_size to decide where the file
> + * really ends: treat the missing bytes as a hole, zero-fill them and
> + * keep counting them as read instead of truncating the request.
> + */
> + if (hdr->ds_clp && test_bit(NFS_IOHDR_EOF, &hdr->flags) &&
> +    hdr->io_start + data_end < isize) {
> + loff_t end =3D 0;
> +
> + list_for_each_entry(req, &hdr->pages, wb_list)
> + end +=3D req->wb_bytes;
> + if (end > isize - hdr->io_start)
> + end =3D isize - hdr->io_start;
> + hdr->good_bytes =3D (unsigned int)end;
> + clear_bit(NFS_IOHDR_EOF, &hdr->flags);
> + if (dreq->max_count > isize - dreq->io_start)
> + dreq->max_count =3D isize - dreq->io_start;
> + hole =3D true;
> + }
> +
> nfs_direct_count_bytes(dreq, hdr);
> spin_unlock(&dreq->lock);
>=20
> nfs_update_delegated_atime(dreq->inode);
>=20
> while (!list_empty(&hdr->pages)) {
> - struct nfs_page *req =3D nfs_list_entry(hdr->pages.next);
> - struct page *page =3D req->wb_page;
> + struct page *page;
>=20
> + req =3D nfs_list_entry(hdr->pages.next);
> + page =3D req->wb_page;
> +
> + if (hole) {
> + unsigned int start =3D bytes;
> + unsigned int end =3D bytes + req->wb_bytes;
> +
> + if (start < data_end)
> + start =3D data_end;
> + if (end > hdr->good_bytes)
> + end =3D hdr->good_bytes;
> + if (start < end)
> + zero_user_segment(page,
> + req->wb_pgbase + start - bytes,
> + req->wb_pgbase + end - bytes);
> + }
> if (!PageCompound(page) && bytes < hdr->good_bytes &&
>    (dreq->flags =3D=3D NFS_ODIRECT_SHOULD_DIRTY))
> set_page_dirty(page);
> diff --git a/fs/nfs/read.c b/fs/nfs/read.c
> index 2b70bd2..b298aa1 100644
> --- a/fs/nfs/read.c
> +++ b/fs/nfs/read.c
> @@ -294,7 +294,12 @@ static void nfs_readpage_result(struct rpc_task =
*task,
> struct nfs_pgio_header *hdr)
> {
> if (hdr->res.eof) {
> - loff_t pos =3D hdr->args.offset + hdr->res.count;
> + /*
> + * mds_offset is always a file offset, while args.offset may
> + * have been translated to a data server offset by the pNFS
> + * layout driver (e.g. dense file layout).
> + */
> + loff_t pos =3D hdr->mds_offset + hdr->res.count;
> unsigned int new =3D pos - hdr->io_start;
>=20
> if (hdr->good_bytes > new) {
> --=20
> 2.53.0
>=20

