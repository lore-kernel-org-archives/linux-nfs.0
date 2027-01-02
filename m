Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892044;
	b=BbiTwWP7caqolwKXjtbb0Ku4ZRpPI+NghDxmTaJwGqc46iSOOJhTra3DcSHU5dWtZmi/
	 AGzo0AZzwfePJ0JRmWJHyCIDarKmtg+VnkkOPOY+Zj14qhcgapopfsRUx4Hvae+rNfkWr
	 MximuVcHcf65ywSsm6cLwQHl33d2z+5CftI+HOzm8A5mb8zFGeler0lR6DnsnZ1+CVLut
	 2wSy5AzJ7r/sL2/YzAymywuoWD/WNQYDVqDn3p1nPNhkO2kMn9ES4zKgim/zkzkLQdw6R
	 XhjTWwRH7rXazdVZ8cJGWxuTPlNYKAD6tLbk7tsleLRnsnKJCsjYLIpHY8pJVGJfmiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
	b=0nWqi2FEUR7P2GgnRkPnMa1aEzEgoCNKMbeM1pKsGRc0OZTGATXfkb9B7wCZ1OnXi4EJ
	 PzuIpMWWKHtTpod2vmgSCVirrcKMlQ6aazPC1aZTEXgRlP45J6BobsRN7S+FwNSFYbH+k
	 yxgYYU6treAFZgnEgSkXzATPzxf24wNFDt36f0mL57+VP8+bDJ9xs19hkNqm0NLkMMTKA
	 lPch/knq6DUIApCEMpBMjJs948ZshITO7n6pl8Q4UZm1HeuWSOsasCqPlTzBiV+aD5DPK
	 xWaOE8pO/33EDus8LESQLIcPqv+4eO0B7TV8Oqo29KeelMNcy4YPvhGZyvFwytAXpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUSxzyq7;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAC4606A684
	for <linux-nfs@vger.kernel.org>; Sat,  2 Jan 2027 12:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAC4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUSxzyq7
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so2718996a91.2
        for <linux-nfs@vger.kernel.org>; Sat, 02 Jan 2027 04:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892044; x=1799496844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
        b=CUSxzyq7xFsS3DKoh5XFqNJh1t+Bu0VntKjA6P7IuGbXphQ1Wz6qwtYNbVluCdIbNR
         pYTsHs25n5MOWTt5hJqUYFemPWnmRa8J8N7H14w8ElDcoo3VSfTS5zmPLdb+5jb7rBTV
         26y4ljwqw4LeeZ8IWrbr6EgBRvh93Qolfg0jqn3l6Lzfr0M5X7jml9NTnP7w00fTTNfs
         Q8ftZK3mM2LYsWH/VcpoTdGq+UfzvQ8p1V90QJLUYdyEGHOsH15A9D4LuUwxdpwmWYjN
         bkBhK28RStBf+qlc+c95cEcx9SYPspP6IqWHSmr+WVlLopGil+6iTIhp7ymri8A4ul+z
         eyTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892044; x=1799496844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
        b=QvYbbQeSy1GfGQ5lky/ICM9+N/cvd0NDe/3nFpkqWsQTh2U0q7Xf0l61updSG53wc2
         zv5DNcD1BjAV9sUSgRFoPuTvb1Vv1KuO977JlugI4TwfRxwcReE8muPdgEoSqvk9EN2e
         ub7KYeoLAPL4F0cCfMOjLbqn9S6/GdOpUTbf1lGtluUfjGAQSm81pJFHdmP0TddODWSe
         MtlNVlfYjG23vY4cg6nzmxol872LmbrPBZF83wQYZ5y1pWp8dHVM6iDsGJXuVMw4VKla
         gwJLvv1jEftXSjq0Rr8w/DzxMyGN4pZvzP0Se2p8k3dWsPo9ngIxvSAuMzQQLV/Y+FWW
         eauA==
X-Gm-Message-State: AB4q+uGskdlrIajCgdKAH1SiPz7vSg+W94MI1nffwp0gbxGaUwvx+774
	CdtD5lxFvbT2dQWsgfVGoQ7oCb4Jqt+iPf8CCM4TzbSYCQl5F9ZpSXXbF1e8Ew==
X-Gm-Gg: AZFdTZd7Gt0GwH/mf8YsIARJT3YM4IhGqAkcuPhn5vbpPaZo8tintNFASOF5ISTvu+x
	UTy5ShLFMxdoRWdOa5+JG6A8NKIKoVfKQzqIhXKph7BGa8DFvZFNbhjwlIERuNbDT6KCnw921Uq
	TBuSrRemQ2IVHpWW5xiwCMuCVr26QhxZSA+FmO+oIpl6AVLUAUwVmbhU8tPhMNFO19nNKZUdJPy
	yxY2JQgP70LPwDCqy1jZLLTs45Y0+t1BiomdeXkvviAxeRPXsMmJkZF5JkuBui5FQfFN69UPAKW
	U20oPFvBxZsGmL4DFuFHD5BQ7NSIuZiaMEsIHY+Bz7+cLOsFu3yu21i8XzIG86j0CAyxMafGzf+
	396u6Anwk7eDzCNIxhwaDGg4c+FDMFnX2V1JAV4pO7iMwQier9gd+mi75E4TQsej3qzfN1KJRdD
	Gqapt7MM5M4sWc0yZasnmzSQXoMTsLjDbkh/BWatKnrALmwHp/VkcCKFRdIeBSY1FBsByMi9FfZ
	92e0jR28kE+AP27qPfZ/QwBdPuHB4mnDksF7d66soZsWXC7Va+qOlfh8nE67jQpmV9dFRjOPenS
	Kor/7j9erCOlKrSzHQnsLlcWqqcMM+Poh6zXXwdlevu+++MC8K7nxkdBPcLf4gQq8zDwpQ==
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr18109816a91.17.1798892043802;
        Sat, 02 Jan 2027 04:14:03 -0800 (PST)
Received: from hj.. ([163.239.22.29])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm30252603a91.12.2027.01.02.04.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:14:03 -0800 (PST)
From: Hyunjung Ko <hj351016@gmail.com>
To: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] NFS: fix use-after-free of group_info in the access cache
Date: Sat,  2 Jan 2027 21:13:52 +0900
Message-ID: <20270102121352.90721-1-hj351016@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102120647.76459-1-hj351016@gmail.com>
References: <20270102120647.76459-1-hj351016@gmail.com>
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

Hi,

Please disregard this patch. It duplicates Cheng Yongkang's earlier fix for the same bug, which I missed before sending:

[PATCH v3] NFS: defer access-cache entry and group_info free past RCU (Nov 30, 2026)

Sorry for the noise.

Hyunjung
