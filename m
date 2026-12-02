Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199375;
	b=yHeipgAYFAzpJ/qo1ssoa2Wmk0yLqznfyRqSl/k9pPm8ohshcy8n5Y13wiZRV1hoKe6o
	 Rr0/DTJvo8JXVAeX81tobW7b8k5J5QMuGvdgJJCz5VDBiWE/1YofeZUz8x/GdLrO+3rm7
	 dfAaxYB0YfuYBJDN+WJmjCoHtF04zXWNtDtmdkdHjH5mgDUvNFGZYcGx1Na+ZZiOdVOtL
	 Q62/2afiV+fhHWRX01U0K/AOye2cSui++RDOcqI/2O0DMobk9tsD+6E3KDTAlcuuXlrRc
	 6xpYSiAbcGdPATWDUW6+Jz5vIPifwvLFZEqB6RGBV39YzDO92dn9f66OQTcrR9I5KrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
	b=eTCcY+xV17LgXBQ4BLGxu1zRe2S6hu2QyC5VXJiTN8TF9M3WdpD0F4e02Flv1hGkULOB
	 lXI0WPzfVBeviQYBcHbMNd1zwZPYL92DFu6V16K20YSG4EIofFf1W8RTIAPuJYn17cJ4f
	 nGiSS5Ozn6CdoV5/v4MQmWQFtiB1LkQbPbr7eQIy5xivoRgLUx3fkqNEf1iiB1DnRS7YA
	 rFSqN5NZfl+VvXzQw9uLXxAm+yfyR44ZVqPHSIz4c/8cg+ra617CAP/7OSaN1xQ4WNmky
	 LmC95WdFzj7XgXJiWphmS23SGN+dtUzp1tcSaghU54AcNTAAObziEPink5iE93FUfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1EE606A32D
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 08:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b59dfe466bso6194588c88.1
        for <linux-nfs@vger.kernel.org>; Wed, 02 Dec 2026 00:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199374; x=1796804174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=otgv2ktabUWR/xnF5U6vJjDK/OkCNEwzWTXh0x4g9wcG2wgms+fRk0hMaMBzezP6Uk
         F4w+t0xqWohVonhKjJzXLCt3GKD7Ws75yKfxAVAwYou6BWus3dSiXtRwj+BN6SnEQ6wt
         jkD9sYn9HdHIBoEBvl/fgvyEiGbW4nhpeLjKuevzck9ZmsAHMHPkMZIuNIp0P99bIfjn
         Ws3ePgW0JuVoCMxIghlqoiITz6ny+ow+TyvAlPVHRuLH0356J23FdFtYrYdp9odDKSL8
         b//TwPtJaDS95TNM5fNp1iuEZ/KtxY573/sVw6h/NwOyO6khzFr3uHhbPtUU2QspGfVe
         SV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199374; x=1796804174;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=R5SMgxig60NiLEqZ5KcLfNrkDwgzMTYpmFYidNqJ8vbskCaEH1ophnGx+DaFs+xMPc
         lQJXH+YhmuhyrOgXVw6ETWV+BujPOBUxpaNzh2xWnFBO/eUYebuisNZSDuBzJycg9l0b
         8sv4d32hwBgGmR+HiLQgDhGLdX9TKPG7DT6sNTCXOZRpMi0Zmf/D6gui4Lm/heFfrqCi
         DuDWXGOmXFisoXF5W/3enWEzqf1wqkXurBD0B6DASH8RkPf1hzpMgfAU61YVY1FN9ttZ
         du+TPI8Bc4EtvyX5CJo74OLaPWbodgEyN7YieoAsKmtsCjNe0fn57n4JcEk25eqTF5Yv
         97Sg==
X-Forwarded-Encrypted: i=1; AL+hErF6FNE3ImKn/KWFy6hA5fJMNH9xlVPWXFBJ+Xl1pH41a4HA3zuItfi97Z8vSuPUS1zWSQ1rXyEirVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mcpVXruWZQ8GcSCWXBE4yhS+P1fduWcY8E0Ik6thmLU7y8fm2
	9NmZXDPYG1SFu9Bf2zKSaiIr2IfihdbBrHC9GvJXLHpsxll3GLoij2y2
X-Gm-Gg: AZFdTZfBT1hUmLEe14kQ0XnKD8ZMhE5WahKxgUL75HQxkU+aeNbUG7J1LLuFvXldSF7
	x4x59Umq6GVJ3Rt9wzEiCRauKOKzk7E57VlNBBUo56zwtaF6GLhwHGwMXp6c4F0FOXXrNnobcFe
	f5ULDEu+cd34ZUdQX51cM7rdcrjTeiz7tr3wYAzfd1q7YKqCLoICOSnl5cydTj3mjBbW1PcwDYu
	URHQiLyoxFkhZFmTVvCe7+kx2UjibBprJNs7iCvhynuC74uVKEDbHQPrgDOTfObpsBTmyTUqBNz
	st035qn4jINzaiXywCDmHsiYmiqLKKO6HIQUsCxloau01A/93uCTdDybdMcf2qkqXUBBj4JCE3Q
	jvigJPhBbJ90Qlf6IJrxWhy40qrlzQTtoUf0+6/aXYPjEPSV/MYnJo2qAEtu8170DKUI8+RKA+J
	FgJQMcUt5rJXVdXvamU7XvcRQGTkYIzo4omaxPZaFbqFgBRVXOq/RC+XbddIn0F+bZN2Wh7YHCm
	qv3lD3yljDwprNKq+PfH9sz2Zqf91rZmlWJ61E82QWjZpZTL/1noSVBDb6N1Me2CoiEw7TzIu6i
	itIMNSyulBuGpLQlSrhCWziVPwVKfP9r41N/G9cCJC2eYhMAFW3UFldzh3vjY1wC6Rrfk85DH2E
	q8rYc1aCOvPQfdLMCCHPl7OgLXmC3nrCkk/4mlk79TsMvigXiKg==
X-Received: by 2002:a05:7022:299:20b0:1b5:7c7b:c1f3 with SMTP id a92af1059eb24-1b57c7bc2a9mr27367729c88.15.1796199373515;
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Received: from ?IPV6:2600:1702:7bd1:29f:8000::1? ([2600:1702:7bd1:29f:8000::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm123760430eec.14.2026.12.02.00.16.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Message-ID: <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
Date: Wed, 2 Dec 2026 00:16:11 -0800
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Content-Language: en-US
To: Chuck Lever <cel@kernel.org>, lixiasong1@huawei.com
Cc: trondmy@gmail.com, jlayton@kernel.org, neil@brown.name,
 okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, trondmy@kernel.org,
 anna@kernel.org, linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, tmenninger@everpuredata.com, leon@kernel.org,
 metze@samba.org, linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
 <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
From: Ammar Ratnani <ammrat13@gmail.com>
In-Reply-To: <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Ammar, Leon: is DISCONNECTED meant to reach an ID that never reported
> ESTABLISHED? The description of ba88a28b47a7 covers only the
> connected case.

I can say what was going through my head when I wrote the code in Commit
ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail"). I
assumed that anyone calling rdma_disconnect() on a connected RDMA ID
would be prepared for the disconnect to actually happen, and thus would
be prepared to handle an RDMA_CM_EVENT_DISCONNECTED. I thought that
checking that the current state is RDMA_CM_CONNECT would be a sufficient
guard. I did not consider IDs that never reported ESTABLISHED, to answer
your question, Chuck.

I'd also like to point out that the reason ba88a28b47a7 exists is
because smbdirect_socket_destroy_sync() waited for the event, and would
hang if it never came. I see that the wait was removed in Commit
4ca76b89917a ("smb: smbdirect: don't wait for RDMA_CM_EVENT_DISCONNECTED
in smbdirect_socket_destroy_sync()"). Perhaps it would be safe to revert
ba88a28b47a7 altogether? Perhaps that wouldn't be correct though, since
then the event could get dropped?

--
Thank you,
- Ammar Ratnani
