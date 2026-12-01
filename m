Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796121302;
	b=aKTjzQFw7UTEOhQ9AJxb8sTr71KZO1WXYImmIAa5dIDytAK9Uuyjo3KlR+1La0D80f90
	 TImCAPkF3m9JxrQbPiYkkGD60xtjDKPPJg2+2Ks4dy2pxA5JRwhFw1eFziE5Gck6dUIrQ
	 2vZP/Wp10UJnElw++kIn29Zu/OSzDDVMcNuGZShg33k4VXFKIYRHFe6pKxk7e/9Myuxvu
	 2BjYC+8rHK8sfmWy7j4SOdiHWihrZtjogsSVQ8g/zNEOgxc7P4oYYNkOuulZM9SSaYfSs
	 Vv/JxAeHm/NlAHW7zVnyjMdsKV5TdPgPpj4hnXXZQ3m4MAnF3iUhHBKpEsEiHt7DkIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
	b=FKX7JxbrWHDC9QToMO3p/uX1dUNRNB2V9zqkrUt4z2pu1ZMPz0e27GQCBXsZqLf8BBfY
	 Y8uhfXymSFzmZglA0VGwSd60EIxjiiRh/gf+ETnp+gs0IWEVzQNZDlvbLt/DD3sw0APeu
	 J2cFBGzeYAi6TTJ9lLcjie+t+9s4Cjw5jwfG01rjV6XqIaaLPUi+b0jMZKT6Oye4/n4Zi
	 Zscr0DURAmLHF7ADfLylSIGYob/IBq3Y/YJgwwwiLjCyVGR5EaBrwueV4vWqza9oWM9z0
	 Wrf/2MzmAnf7CidcMo2aZ2yG8TKYg8ds7iUSuMkx52mF2tjk3PH9kugbM6Dm53NGLag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=UIPheMrE;
	arc=fail smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B1C606A686
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B1C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=UIPheMrE
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d2da166818so6932705137.0
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121300; cv=none;
        d=google.com; s=arc-20260327;
        b=FwbfXMIOgR4lGqobSgoRhxj/8JXuSaSSKCBj5lfVDpk0/B/dKbvhKUzAtELgvWZahN
         svIZWwk5D3tplzU1tJeF6q0a5Z/oLIZ4XJJ7ICyMmm2ypKDMHMAOiPdOzFnkSUcTG45z
         iyfcGcVdVxgKQvZ72tMliTXxEycEDbhWW7ufdXs417tD3R8ezfg3GjkDnNifVdb5cj4G
         EHBQHNm2+g91JDcmfFrGI1ierd5M/o3b/4V9a80onKXEyD+vdxQfvN31xk2cABsngrjK
         09LGgJ5HpD61Fq+Zpor6dgG6+3RR65UfT2+B3c7Nku4yP8eLMLP0pIc4HSbRIxxS+Fc8
         7zfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        fh=jFaaBPHiKH+sPn8ovcxpfO+Mn+Pb6ZjePIJZ7BWyPsM=;
        b=CoUsArOdJFqsomyRzxXjHsHYJGiU7rItmfpwrGoH6gmRcZ87jhk3pOXw0XOVOJmfit
         LgN8RaFy5xwTht8YrfiaRy3s+qKDjTApGcJfcJ+w5lMWJiQShzd+rzcB7mdrOiOvtYU3
         ZERGaeNvfBJ/mOn4oxiY3ePALRNbVgbvtH7Y7H60t4Oiky+nP7aLG1u64z6vz56yd0Gl
         4+/8a2NoZLeHRMiq67POcl3pw8zZcRgA465nJsHTzngiybqvXCyLTduNh9Tj914RnCJZ
         ZH1VWtxVjTAg11+GhVqmWow0oipMV+ZpYNi6AcEpcGd8gTVsnqvuy/c4SLwRpaI3o9e6
         QrFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796121300; x=1796726100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        b=UIPheMrE/nwu4e/S2eQSDUo9S4iOe0zcSScUCbBoRXU6Kbsol78zIV3fIHnKX8upGB
         uWq+Ao+Amhob/pMqR3d9MadW/Z5yZAILEircqgU4/LUSE09k1ZobMrUqtV9ASitYcZqZ
         XBKFVdJzhIqRbVp7s64aCj80DOK5W6CxLdMwh4wPhJpirLGROZIVGDOFF72rWoPbgjZI
         db6JrcjEIVqS4gIrLLUMLw3hNsS2Ixfmv/ecaGwItf7ibRetHk1kPOvaild+H1RZX+Xg
         6R3IVaHM3taTsuuQIOzIrdSdLBNnyAVB9faR+vwX2fEjvkd1PUU0m121w+1mstZKcGIJ
         +Xng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121300; x=1796726100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        b=1F6l0N9w5qb/JDXDdIJFIjDuaomxQX2sFzJ7+FX9G/88BHSzGeFKnlpJoSRqqMdoI9
         iB4kFWuM09opsffBoF+I/WmIq1zkDMJDHPIZIgoBFFLjsc3y435qo50iXoN/D3ia2ltN
         ZnpIV6UYlmibHlCzx51Qr9HhDdIkxCIqtmrKjZRR+1LLtKjTJIOVF4WJfgBFZ28A8o5R
         noOcHKX/Ke2A7t8dmhkYYcZgiYNrIOP7Mxs2piFFQassjCZmAErv2RuRQTnK6u0RZR3U
         dsx+7OUYzrR76HJ0hziEXmlldNXR5SwXg6LQ0JbZUc+O1AbcTwIT5tIh9wYzo3Th6UlG
         yIVg==
X-Gm-Message-State: APuU4Z9Pvu0wiGAZZrLhfnaYn6TMJO7NI3ILnIxkbbTUOjarTIO6afEm
	Bzfxo1xQPKDd8Z29xPlyUqwKQ02aaXZXkuPuKyStn9S2sPtYZRmofcpp00jVEZq0EWi+DOL3hXD
	bXukTbXemIvI12gj6Yn/fws/toot3o+XR+giogznm8w==
X-Gm-Gg: AZFdTZeLZgL8Fz+tiJPwuZDnC+TtCwQq+pAgfq4gHDTFvxH3NFZ8qTsRPrYeOFsiIsT
	y8C6UEhaeefigKTsG6typ7ytvGAPV3MnKyDik7sVQElJbXbQ0uQIbyeE4M3iFmbdzztloqoijNp
	BORv2XDRnsT6/YZwDgSOGJUfUSY1pq8tY8uhdl/GZ5u4cAAOpE2z1Rc7b7gCqPhYJ0o2sQmKFr7
	cG8EQ5S1pxhRbt0zhb0As8tM+888lG6TNpKp97sZ71TXVH9tJfk+fxMbYrv2Up8EngGLGv4fJ0s
	o9byzFyxHQSYtguxAAzBlQi6kdL0Z+TN9bTswKBXGyubCCt7UxyTvbO/n+3qOjJvOgNuG1O6ea3
	6SedcqnICfzHkjdiFHs2676Kmci/n4TgoMUEKbGBc6D8UvzhWz1BJbmKXlwlv7i3ZB0w+swV35I
	F7W/j0/519BB6m
X-Received: by 2002:a05:6102:3911:b0:7cc:3eb0:6ece with SMTP id
 ada2fe7eead31-7d739688228mr24247497137.33.1796121300510; Tue, 01 Dec 2026
 02:35:00 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130161103.1972677-3-avi@lists.scylladb.com> <20261201162835.FD9ZTWyI-lkp@intel.com>
In-Reply-To: <20261201162835.FD9ZTWyI-lkp@intel.com>
From: Avi Kivity <avi@scylladb.com>
Date: Tue, 1 Dec 2026 12:34:49 +0200
X-Gm-Features: Aa3M54rnTOenPgaQBQBiT4vdWf_24c3fgxBdRB6ERu9POCjPQke4qykglNGkSKc
Message-ID: <CAF950WKQmdhmrsbMuCn6TTCfryHGtVC8ajjAS6HnNJkspx+ijQ@mail.gmail.com>
Subject: Re: [PATCH v1 2/5] nfs: run the direct write completion tail from task_work
To: kernel test robot <lkp@intel.com>
Cc: linux-nfs@vger.kernel.org, io-uring@vger.kernel.org, 
	oe-kbuild-all@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:41=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
>
> >> ERROR: modpost: fs/nfs/nfs.ko: symbol 'task_work_add' undefined!
>


Thanks bot. Will send v2 with a new patch exporting this symbol.
