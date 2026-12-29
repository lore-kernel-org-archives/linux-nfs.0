Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798569493;
	b=o8wTkZiS315gYgDoSRbacp5w+kcKdUqfDwmE7pNaaUUbaL6dKlbLitpJu5UdihYqBzh6
	 1BM3wh0v5WT6kxoN7iMpuf6MTgSKotvjAdDuPaKPEt13KOhzpCWqqdoqpm3wBB0B3WfSG
	 8Mh7qBvfa7kYHEOZdjePt+rcVxb0o6POm1v8osGPcIx+dHLu7oaKcL7PgqMTR67GWwhSp
	 p6rKrY+IgJuBN3ZvebZ14TMo/cG7D0dTznh7MRZwa0FrVoYpri3HRyU2KCmY8KyvzJ2Ji
	 N2XtftLUmr9T/FF6SYLNJFWZ357yGgIQ3llY6DL4iF/oBK1PRvQCafJ1hoMBuC6hjOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t2O+4lVErWZsR27hD+eI5qp8RqNrivCbw1sMeaCmj/c=;
	b=dZGDkAHiiIaokUaAYoRscz6e0uNTnvn3/zSnEx23RgB3LFfPJb79U/UXWMcQQeEwAShH
	 6yTu2Q+IIzR0OBYl06SjQsCUjTe2+2LPlBDFBV4fpiY9FVvs3u+3vSx9PY7z5WuMbdcca
	 ObahNg91w8PKkTJKwp2BykEGDK1YUTwtb8tUUr76R6YhYTrm8yXEizGqu2f5AC0BIJQAO
	 rRC/oYQGt8aaCjY3XcdXlC3025E2cDVir/+kSVUKLPHnJJu7o+EeBKbQFb1nXom7vHyUT
	 zwtuoj1yHOsuk1GDo4589z8UuB8Sab6Q4TNfKoVz/XPhY85zOhRZsbfA1IDUh6LColg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3beQ2Nl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A488606A335
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 18:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A488606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3beQ2Nl
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1c795bc47so2981946e0c.2
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 10:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798569492; cv=none;
        d=google.com; s=arc-20260327;
        b=LtzkV/UAh45qi0QhHA+Vbqp2AUs+qR5fzb6ZMXXKHcU2s28pu+caDRb7SQblVLszRe
         ltXUCgTVwU1dB8i8DfpesoBafS5TkcoWYDQjRc7580zEpiXbf49UPQXtU9IQYlF30b2C
         dHU4zXvfM87SvfT3H+9fUdmizYdnQkC2Cp9yhQm8Ji0tn7UTI6MH1g7t/Z1Ee47TVuDL
         koi1L0B9LHqL/fGLqK2aH9hkPLhUl3qP7mFkA4BkqvFttygOxztIbP5UIa+6nZHTDTwi
         v/cCW4AMoao8tCIHF4F2w94+EswBjti1rAQau9tk4vNSREQsY/YxBdtTS/jPe5wFDGYY
         nG8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t2O+4lVErWZsR27hD+eI5qp8RqNrivCbw1sMeaCmj/c=;
        fh=D9q4SgI5fyGQDTC8I3jnCWFCJq1iqKO/AL7qBmPjneM=;
        b=Guu4ZWi58rJokk5N9AY/PKOOe4uRVxuT1+sQH+f6gNCYJPmXsXon+OH8Zzln2EuoEM
         f7y3q1kdZooUo+u+QepYl31VYRVUX1iRF89Y8Ue0izSB2z3+9g6OXVOS6JYe6IhYOHbm
         tzEFW8ECJW4T+dQ0xDH+kRI/72b1rt8FLAwnR/Kdryp6Jr6Q9a6nfOxH8iMYUu2AjBzh
         hPh3Ausw44yHTk/uhf/0vKXr6b/xhAUYvkzzGewOroz5gCiHkN01u1dzOIPy6OXMtAaM
         fLKE3hJg8/0XfGU3GB1RjpbpJsM49gvJcrKDVDRXRQ6aGeXJqCP2Q0Hhpxzokq98o9Ak
         Sqcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569492; x=1799174292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t2O+4lVErWZsR27hD+eI5qp8RqNrivCbw1sMeaCmj/c=;
        b=k3beQ2NlqbrlvfqaoUMgF2xrbBSj5b5AywNTMVubSaDUTgkTiF02y9Be6AmmPKWZG8
         GJ2I3RQ8cucdx8Z56eo5RvXarvDRR/5IBclrD5uBlHQNfD4hYoEAEgN6Cu8Fqw5myB2t
         1e/PW0poWGKBppqNPe3+ZO+sv3CvlvTTiW650WNAhNZx4ySvIJ5bGWny42jQHDMALr4M
         3MOG2S0YC/Ph88uVMCEBIBlz+fGw+26cPpcdIsPDfrTciBNMGIKHDDwewo2CXuaH7l73
         feeL0IHA1NjaEvLJSvodZzSdfcfbJ/ZDT+6GFArofcTKkcP0g8Fdva/EK3OrdJik4AoG
         8qLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569492; x=1799174292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t2O+4lVErWZsR27hD+eI5qp8RqNrivCbw1sMeaCmj/c=;
        b=egnJ8HxvwDA4oe0FTHMt0UVBNKzvKDbH3TNJwNTw6ApiWnpSNKmq1aC3Z5jOumLBq7
         dpbkHca20/V8thoiKS8WCda/OEDrqylHKbw015scsoXHoPxKCLKOERDu9o2VmXnQaTOJ
         cJqRpc6oI/0+djQXk6eyyX+EAq16QwWouH9ithrbdGqB2yDi/oprqEgmTUiXKY2UBLqY
         QCuDJzucajkAojFUykvhD+Nb0uKjXDPAJ0YnF37b0tX025dYF390CxgSbk1G+sM6AXVG
         /wt9QqztBcyMPrIQqS9/LJu9rwgwfPWXxRSLgxHaua1wGrJIKCYJz1LHsuY5x+pvlF+6
         vNOA==
X-Forwarded-Encrypted: i=1; AL+hErESLiOcM3rrdPkivs9VtR1yzgs/eZla0I40hiKO6oMpL7562xiiF3xOXmW9F+k1t5hYZIoralqYF7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgszebJPX48FrXk+4tJxMSepBgeNHjnlKx35U1iPe4zEFGIAmq
	s/iRDcewkj9F0t7YO4tzF0VC6fcNRZOacCBuUXk8BNUGd2oGwamxugBey9goiqyJ9DHzRJu7HZR
	kreaMX1iOoIkb2DQwq9HtwxXvGVMDDsipGOxTQWg=
X-Gm-Gg: AZFdTZe0IW86BvGlAvhA3GtgkLDatK8h6Aj8ewFSMxxxyEVA/YQMPRrRO89hviw0Z5u
	HJF+24Cxj6M/1ecufkRfCcue62KG6qNLFkPuQUDKX8A2TRri5eCkK+r+mSvO56jpDjUSWt/neVH
	gk1jgSCemNhAGBCWaYizOufoN+bSiiAc90BySWvwb9hMmvuo9cmsoy5PfPZdGBuHo9kMeKRw4J1
	O4rurD+pIKtAqZ8XL8XwEq5yn2tqO67A9NpTv/1agK5en1pU8KOGnV9S+75rSlmwcUOCChhZdFp
	c/EiZffVk7bq3nXNoPTfZQOQ+yOBHp68muM/953azX9uApBQ2I9Qx1i6rsxC84O+DrPEq14dCtQ
	HaL7yv1QsDfLlNLnVZYXGIDR9g8Wb1r3AKwRjNnA6L173LpEI1rxYyxEHlAKgujauKHg6bEzeUn
	0r5eEcxiTzso1L4Q==
X-Received: by 2002:a05:6122:e149:b0:5f1:c955:e7f3 with SMTP id
 71dfb90a1353d-5f1f4c04066mr7259729e0c.15.1798569492218; Tue, 29 Dec 2026
 10:38:12 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228143238.2810738-1-zlang@kernel.org> <CALXu0UfH+OxT4JtxGMJLNNRMGeVNcb_svcosmpRUdz8dY8MkSg@mail.gmail.com>
In-Reply-To: <CALXu0UfH+OxT4JtxGMJLNNRMGeVNcb_svcosmpRUdz8dY8MkSg@mail.gmail.com>
From: Zorro Lang <zorro.lang@gmail.com>
Date: Wed, 30 Dec 2026 02:38:01 +0800
X-Gm-Features: Aa3M54obG0PU7yihm5oppPEk6XNqxMWQncirGGHWif42bce1jQss9qHOyi5DE7U
Message-ID: <CADVQ27q1sderwa8pqb2_u6C8DPeSq=aw4rBKSFNzL+Ug97hf-w@mail.gmail.com>
Subject: Re: Linux NFSv4.1 client, only one backchannel? Re: [pynfs RFC PATCH]
 server41tests: test CREATE_SESSION forechannel slot minimums
To: Cedric Blancher <cedric.blancher@gmail.com>
Cc: calum.mackay@cdmnet.org, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 6:47=E2=80=AFPM Cedric Blancher
<cedric.blancher@gmail.com> wrote:
>
> On Mon, 28 Dec 2026 at 15:32, Zorro Lang <zlang@kernel.org> wrote:
> >
> > Add min_slots-gated tests for servers enforcing a minimum forechannel
> > slot count, plus a backchannel case in the create_session all group.
> >
> > Per RFC 8881 Section 18.36.3 a server may change the forechannel
> > ca_maxrequests value in either direction, so a server enforcing a
> > minimum raises a request for zero or one slot to at least two instead
> > of rejecting it:
> >
> >  * CSESS30 (zero slots): NFS4_OK with ca_maxrequests >=3D 2
> >    (min_slots flag).
> >  * CSESS31 (one slot): NFS4_OK with ca_maxrequests >=3D 2
> >    (min_slots flag).
> >  * CSESS32 (two slots): NFS4_OK with ca_maxrequests =3D=3D 2, guarding
> >    against a server that ignores ca_maxrequests entirely
> >    (min_slots flag).
> >  * CSESS33 (one backchannel slot): NFS4_OK with
> >    CREATE_SESSION4_FLAG_CONN_BACK_CHAN set and a backchannel
> >    ca_maxrequests =3D=3D 1 (create_session all flag); Linux clients
> >    request one backchannel slot by default, so a server must not
> >    over-restrict the backchannel.
>
> Why do Linux clients only request one backchannel? I thought the Linux
> client supports more than one backchannel?

Hi Ced,

Sorry if my wording was ambiguous, I meant one backchannel *slot*
(ca_maxrequests =3D=3D 1 on the session's backchannel), not a single
backchannel.

I only mentioned that as background for CSESS33: the goal of this
pynfs test is just to make sure a server enforcing a two-slot
minimum on the forechannel does not inadvertently reject or alter a
valid one-slot backchannel request.

For more details, you can refer to:
https://lore.kernel.org/linux-nfs/5697cd18-23fe-46ff-8bae-1b594dd39f23@app.=
fastmail.com/
https://lore.kernel.org/linux-nfs/20261228135211.2799814-1-zlang@kernel.org=
/

Thanks,
Zorro

>
> Ced
> --
> Cedric Blancher <cedric.blancher@gmail.com>
> [https://plus.google.com/u/0/+CedricBlancher/]
> Institute Pasteur
