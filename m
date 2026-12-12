Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082343;
	b=FGveNmX18wyYNEM7pVKhBk14LhJlMxCSVUhzHuw9LQfhA6F1ZxkW+0fsDQ4sRvIHvM+n
	 45BAy8Fs6ISy4QeH9R01hZanrnDZxz5gccTWLbs6H/xxo53kRWRNBbovMwF1A72kwZ0EQ
	 x9lW581peA/tTl0QQSLzXhj8VeliGkMrIB/m0GF5HZk4GYSiOQB9tvX1hfXp9keYEfPyS
	 gE7K8x0kaIy8zmAWK2dFA5CSMlLU9ictpAZKuYTcRu4kUoHphjVmHtD9CcNiwakWppTSG
	 91vKCc1XEosNnzokLxEf6ixIfh7zVsktLV9SjGD2YdpD7z+YR068WH7KApUkOUthRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ncq0wekzJRBzq8BdthTscqgTmA4ppW65RyaYZxio/s=;
	b=c4KpQQBZ6qgi+tIqlGCyCAtDLte6a5YgO2BnI21iDUGwicuW3x7axjeOdGuIAUHqH94q
	 Fkicwi4XbXyRLbk7Fiev1odmCDB0WKVXbGMWB8XeAcrRDryQHujkht0Elh3AHHkak8cc1
	 Y4C+8LiFI5zezFGzyLKu780lDSSur+BEy0Zj42c/R6u3iOu54Dk1zSHpbuhbgBSjBYx7z
	 pssjyJPGBrz4eGLHVxj6LPWX64MJ32Ec7EcQrAxFOIlXBORIEMQvVGuvT8kqCN4+jJdc1
	 daVfK7kiNpQ5PLMOuhMN7HhKsON2S1MebE18gYFZLW2CBfwz5zmJvABbq4UYyktw+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=SLScOAKE;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A45606A31D
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 13:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=SLScOAKE
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-3869f03af6aso1787112eec.1
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 05:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797082341; x=1797687141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ncq0wekzJRBzq8BdthTscqgTmA4ppW65RyaYZxio/s=;
        b=SLScOAKEtEea8R7rE5iauFte4XSiercM7AVzu67ftGkoFI8tuG4E44sNVjyaVUGlv5
         KVCK+78KxhRZ7QYpHikgAH+6wra10SllTi7WSdU2CVqGyeag2Kmdz4E99DXWTh7p7Bin
         2isn5XglsK5nY47RJfHhn4rv5lG71mG84wRRy9HOyzq1YmELckxPoaQ3FSRuxH3Foxff
         ReBrfIIM7lBai0ADhU8hoFTCuoh+tUoCVt9BFUeNGucShF/H1oVaKr2mhc3WLMGSDQLK
         0tBDldxnumU5L1kXRZ6+PLKv9ErCfcluOMYf1W8bt1Kj3ffBr+OgPGTPc+iPOSEOsq3t
         Jhaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797082341; x=1797687141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ncq0wekzJRBzq8BdthTscqgTmA4ppW65RyaYZxio/s=;
        b=P74LTdMFF2JLKZHZSq1UqHRK9EkDx6ypgFgISz84MQZNzQ8uvzQCgYUGu1zt8QYsmu
         7L7OMwXRWsem0MHP3UW+23hp8A3swnBlIwNacXmPSNwpFah+PgMmf46+BRWrSqFzfbCr
         +cDhIMFSFt6o63nUWb06aEMJ75Z7QtGKDHvwyA50rkhjJxq87szyPvznhHzbgPSasngt
         UFfaSDy75GCI/bQM6HJovwoh4lIhcLP+0FTVhEyhQ78vngbKw1PXiBplkm4X/048inBe
         VqVCLgB2+bkKPxOfk/mUu66uBDLpdC1CNmieSvNPl5FaNazfdvdoyFqgwsBF4FpXN3sE
         5iKQ==
X-Forwarded-Encrypted: i=1; AL+hErGlF78MWLVae2VMIR8caT9FBBlt67rriBIvMgx5NjXypIIzPT+bbBJYSxqheK/Q63OEsOkjxBKUcr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMmUQjRWhip9TQN1RgvF20VMLRJsH7m9NQ5XKxkZdYmJfoIq+X
	LHJ9B0uErcaMVy/Bq0OcumyhBAxPSoiZ+KfcUbZ4+gv2aXjfNM4mpcu5O/IYKSHzD5NdmPIsFV4
	RRlRSKrAKbnZVBm0tbIomEzUZ/IaeXWQbKnqH
X-Gm-Gg: AZFdTZcABieERRuV39KxJJEvFOG24XbaJDms3IpTGzlzWahrvAwJ0b21tbqq6IqkerW
	5LSySRLGjIbTEGlLD8j09xw9ZyLdKZD47X1VuPOdC5bjd+un6KEr+mp9PB5g8L02utgOFPPUMAg
	QoQs6KJfYQcq4swR/wPDMx0AQcq+YDkiLKu8F2mGrpOHL2ObQihTla4qK4Mdd7eMw4dOHj4ZWJx
	fxD/kjsp/QSJvWh9kfe6n0FUBer6giAYt55gFsjr94Q08HFn5m/r4v54TT9qKrmHHCb7bTq+uWi
	DCJtFjZH/eLn61VWmcFRJcjJOQHLe9ZlckiUXV0TmNIb4ZvJk92oKW0vMSMiwp85VSzWKXQcnSZ
	on5SK9tcaJrDpBnc53WeHoPAmUp3OUqeVr/klJ/A=
X-Received: by 2002:a05:7300:d706:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389f4bf0131mr2518347eec.3.1797082341122;
        Sat, 12 Dec 2026 05:32:21 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76de544sm228232eec.20.2026.12.12.05.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:32:21 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id C21E43400CE;
	Sat, 12 Dec 2026 05:31:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: jlayton@kernel.org
Cc: anna@kernel.org,
	ebadger@everpuredata.com,
	hch@lst.de,
	jcurley@everpuredata.com,
	linux-nfs@vger.kernel.org,
	slingappa@everpuredata.com,
	stable@vger.kernel.org,
	tmenninger@everpuredata.com,
	trondmy@kernel.org
Subject: Re: [PATCH] NFS: count write congestion in pages, not folios
Date: Sat, 12 Dec 2026 13:31:49 +0000
Message-ID: <20261212133149.1932275-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d22c19de7ff052a5aee41d2ed534a9df546dc75a.camel@kernel.org>
References: <d22c19de7ff052a5aee41d2ed534a9df546dc75a.camel@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> You may want to take a look at the patchset I sent earlier today. It
> fixes several problems with congestion handling, including this one.
> 
> See:
> 
>     https://lore.kernel.org/linux-nfs/20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org/
> 
> Review is definitely welcome!

Oh, perfect. I found this while poking at write congestion myself. I'll
definitely take a look.

Trond, Anna - my patch here can be dropped.
