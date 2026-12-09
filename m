Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796809435;
	b=xW3oqQrx+7tONcIGZ+wF6Ndk0GcwZKF+hXnFU0jvXS8Cu2fBmuHYQPnCbY2tCGjI1wV+
	 tcO1UGIkIbu3qg3JsQLYm6/6Geud5eVjUa69EzXgndJyBVOMqYhknqSCUfXZtbz6WndxS
	 /7pHJ2dxDKHk5vcf/emJ7zF0fcryDKCu56Z8q7IHa4Q3zDO7hCj7+NJk7BCqsOGNey5DB
	 fSY/SrQU1D/fGnfvHjnrm7rGu5PEtO6ABAXk5oa0RFuA9uQ8/7vvJT24aDheMlrkmsDKu
	 Kx7Hy5567h/wDTZzRLq2PUhjLRaCLoMe8pT3JcMOQAJ4rx/egtYITp2OTkpGoFenW7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=x+2076KKtDExafvubIMyCmSr7f3A7RVOPTIEmaxjlcM=;
	b=0Hrh99a0tO7z5DJ4Rjtd46zRxAOl2ZnLHh9i5g2E1Esl4fE4OLUt931TwQBZK8EtMGTT
	 XYrajyNQUCGVb7yGjKVQrEXWQ6NQbuxiP/sLP5NKxgG+P9lks9uNCUUYkgRBS55EZQFOj
	 SOYFSqiM1Ygl+K9zWmP7Fiyi/55t2pCLs4Py1aVpvwd56BYOhsw8aWfT1veU/svC5J+QG
	 EmghKhhLPjjxcCU2hO/NawO+YsWr3p5Vwj9d4J/Uk8L3AFxda7Y2ajxynB0ks/1xWGsFW
	 xl1CacTLnqgEH/HvA5gHmJ0XBf1IiTnOzsRHU1IFocer5MshPk8hF1AIMYbsqm7tZoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujGOApNK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CD0606A31D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 09:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujGOApNK
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5545be03b2so92227066b.3
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 01:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796809433; cv=none;
        d=google.com; s=arc-20260327;
        b=o+LS7V2Mu6ixWtmdkIzdqFiBaNvk04DCjadGPJMuEUvN/5wjNAiWQbwxOjqhhTjPRs
         sJornVm77nVHDc+tPt2AjcoWNOL5AEHZsZPqN3gtgEFWTXnJKeC6nQo4CVQ4O7jYqzxl
         +M3l+yOdEs9VQmPGi8vOVKhHgZU048YSDrUeit04S0fFPxFNDcCMQuXo69AZ5mB3tis4
         /V7vNNU+++o6culBaPTOk7UhR2GSRl/CS8dGHaPhuc4HwCNyHMKG92Kpd4k+qNj2NIpQ
         osQINFQJ1Zv697my+0vPzoC5rja9bzkmQeZkGRCpRdeYFYVlVfvuDtuY02jHu6lOPs7Z
         PaBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x+2076KKtDExafvubIMyCmSr7f3A7RVOPTIEmaxjlcM=;
        fh=Mys3y4MwsHRytUQMpdfGBn3oGRYLcLloxNwkFYMYMmg=;
        b=VXm+3nNlaNMAg/vOnzd0B5CfEywOxr862XxxWnDvYpPoH1MNcdAlsUorDRLnf2zSqK
         b4IxT0KPvFvFumic3oJgXJkJhv9/3ZdZ1HpRr1JyRPwTH7jOpcEwUHYM4epAuT6Mh8AR
         25bOhEnpwogaL0HQ+z67PxV0Ma5qpOc4sX65NqUxH0MzuhJ0tqtM+BQU0XTKGQlOk62s
         mvE3ueVU1vMoIDv8RbzIkHTaWutvVYMcIBndYqNoZzA6tT9lHvxwh2pDUXmSauOCK9Eu
         9r6WNkOS3vgVbpNsA99SAXLsFacaEk+CbzbnH8SX9z8geb6cS1gaJityiXl5SrpompYg
         2KBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809433; x=1797414233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x+2076KKtDExafvubIMyCmSr7f3A7RVOPTIEmaxjlcM=;
        b=ujGOApNK/eW1BewUmrL8BsLqRIVpWA+EyZy37IanCPLPJtTj6k+wlwLQuVKFDZiP1m
         hyzTkkLG/Rjf1qNRjHNemi8MSjHcWpzKJ4uFuUPeDstbqI1nydnJ2+fjBgV5O3T1gXHf
         bgu5J/RT8eKLzHgjMvcoL7aTZVZm+x/jz0/lgU/EGnq3AjfesWHggi7s6jrcBZcYbdXU
         mRRl8XsZzQvshiv7wc/3LqLi0G6TLRVcfoSQPl5vXCLJ1pyehXQ+L0ERs/2mVSLd9W9J
         q9XwqNkZrdEQCrP6Y8sFPn9ZqyVxwtnoNiUnu6UUNvGS+yj73n1s5od/MFFr7xZjVb8K
         om7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809433; x=1797414233;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x+2076KKtDExafvubIMyCmSr7f3A7RVOPTIEmaxjlcM=;
        b=WXeewtUUMhMF2p4MbPy4dbKl+g+zPW17BxRdsTqt//BprIL2rVgSXDXyMKPU3vTUd4
         87O0/4P0l2sFYDvoFvQnBNrn1Md8KB8xy8bDwKmSbKkfyhhsNJvTH4Z/ZR9XI4uVQQz5
         qRl4eh1FZveUC3DMmknAL6EepFLQ3AhyV42gcPxC7OXgwuD4UKT7ByFbSBZ/4PRMqF0a
         o16i9ZlpHidZ4iZQLIU8EnYJafCqaEtUkEVB9TlJJXlwgPHmyTbSvSma0GGGmXnHs2y/
         mnauaRji3sz0LwjFE8Ny9uNbZTC6zm7wBDFcZyXuZOS5aLbks9bG2WCgvphiRBQvPNOP
         K41g==
X-Gm-Message-State: AB4q+uENYF4ZUkcdkgiSqqw/HuKXgzGnIRF50Yr7TG3k2PMy56WMHc+w
	8/irI6MEw+LYNL2rigiVSwZEPsi3DyXRDqq8VQXYjyU8C/0GTtrGH5KvDZ9a1oIVOzyQkNvD4UI
	YifRItW2cubURSbcZElFnctXlDVFZqToMYg==
X-Gm-Gg: AZFdTZcy4XgrwE2+m8DhZx18hpAmMiQgDTkAHy6Mt0sNoEjheFFOpmq6j9MHXjh+Vio
	hhNhl73V6+s+AUu9vM21cnhh7QaxECkQTptN1O4ZJnHfQjHgELPyybRDI1yBt/UB8Rs3BlSsBv1
	LqrbCJkQRIQAsBXl+7Re6WjcnPA77rOtOE0Y1nS7nv+Ns4bPwcPmDlWaB9iLngNZN6s2iKDU9Nt
	ncZiZkqGp9EHGPOkIqaSCdZjfFVoU1qMEMzXwy9da8ENnZbKg/DPVGYTPYcxK+D+8Qr2ZJGkiYN
	jEaXEDPQvOBBv6UawvALmX7Zc1tXqa/NrzbFpSHsRxi1deXq3Dyhupk60302nihtRWMheZth3qd
	2BKczk3S+miro8/0OvS3qjQq8KDCq6hG3KRXdHO8m/krAK88Dl5gqa/d5uGal
X-Received: by 2002:a17:906:9d0e:b0:c51:2064:1958 with SMTP id
 a640c23a62f3a-c5595cf1597mr146017466b.2.1796809432880; Wed, 09 Dec 2026
 01:43:52 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHZzugapKzH3JRs+uegvsUoWmQvegWwi8Yyq5A79-7B_OL0drg@mail.gmail.com>
In-Reply-To: <CAHZzugapKzH3JRs+uegvsUoWmQvegWwi8Yyq5A79-7B_OL0drg@mail.gmail.com>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Wed, 9 Dec 2026 10:43:16 +0100
X-Gm-Features: Aa3M54pcBWjC5GrKJyW0wr_rNS0e3VR5P814XQY8WYhgMs3N2yAFU9Ts1OrXGsA
Message-ID: <CALWcw=GTn3X+2J5A5BGF0X8CNLWHZh27xLRuHJ6s8D9Z0-6s5g@mail.gmail.com>
Subject: Re: NFSv4.2 client: DELEGRETURN before dirty WRITE on
 write-delegation recall?
To: linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:32=E2=80=AFAM Suhas Athani <sathani@redhat.com> wr=
ote:
>
> Hi,
>
> I have a question about the Linux NFSv4.2 client=E2=80=99s ordering when =
a
> write delegation is recalled and the file still has dirty data in the
> page cache.
>
> RFC 8881 section 10.4.4 -
> https://www.rfc-editor.org/rfc/rfc8881.html#name-recall-of-open-delegatio=
n
> -
> says that on recall of an OPEN_DELEGATE_WRITE delegation, the client
> should flush modified data to the server (and commit as needed) and
> only then return the delegation with DELEGRETURN.
>
> In testing against an NFSv4.1/4.2 server, I am seeing the opposite
> order when the holder still has unflushed dirty data:
>
> 1)Server sends CB_RECALL
> 2)Client returns the recall successfully
> 3)Client sends DELEGRETURN
> 4)Later the client sends WRITE (and sometimes COMMIT)
>
> This showed up in two setups:
>
> 1)Two Linux NFS clients: one holds a write delegation with dirty data;
> the other opens the same file and triggers the recall. The conflicting
> client often sees an empty file (size 0 / no READ), and WRITE/COMMIT
> from the holder arrive after DELEGRETURN.
>
> 2)Linux NFS client vs a CephFS/fuse reader of the same file: same
> DELEGRETURN-then-WRITE order; the conflicting reader sees empty
> content.
>
> The server appears to process the compounds in the order they arrive;
> this does not look like server-side reordering. The NFS client in use
> is a real Linux NFSv4.2 kernel client (not pynfs).
>
> Is DELEGRETURN-before-flush-WRITE the intended client behavior on
> write-delegation recall when dirty data is still only in page cache?

This is a Linux kernel bug. use logic: DELEGATION grants you the right
to cache, DELEGATION revocation or willingly return demands that you
send your outstanding data first.

Please file a bug, and post the link to the bug tracker here for reference.
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
