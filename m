Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282103;
	b=2adLDNQilTrM1ZKJMmHHWjXxksNfwW83zoLttL7eY7gEYIeH/+w0uPc8oYqz3WlsMzcS
	 VSO783VUFoRvEH8X4NEa7cI/RKfvYwTeERFtFAKt5SLs3iedLnQErq4PlEmFCJO4wKpQe
	 ucBf4FmzkJMNM/Z8ipoI9T9RQfYbQKi78dqz31ULmXEANHo/Sjm0tmhJvXMIMK1koMcbw
	 Q2D3kiQfLBDtKXo5sYS/dYf+p7TwV7oRcnPIl5ZKvpXz1nTTc1NUKfSUv/wTE/Wwrb2in
	 dMRKKebr95uSX/kCc70KS0s1xGv7Ik38HLJ5IsqcuZlDxpRhBuOaU/pneXYwVN5cOsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bcsVf1nd1yrZw1mcDAofjnA4GacOX96hACGczh/UOn8=;
	b=VqUpTo5x9166cddIp6PXnGemgABCQjnBDuMQ/BWEqif5JH3V/n+3zuCY6ZkuFAhxf7qE
	 Cs3GAusQjF6zrw67ZGZn1GpwveLHHHdVWq9HWn0wWh0AoJlMhk1BtSZK8gMZwazohVOd+
	 nhWkQd8UDvkPmvvrUdrtuiWioxI6tP5Djw3h6llCTiiSh/veBUN1u2NZk2D3PdHcuqZM1
	 oceTtXSHa2fTKfIYXEgggUPnuXp2wpQc0RQ33ytq8ZKnL58sHOjvLosbGE1TQIwbRojHB
	 jfV1vnKe69m5QuecucRpW8d8CuKHl7dFp2BmIXNnVk8QfF/Pxx6OtE0deu8njEJXM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=qlpnL+8W;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F8D606A331
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F8D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=qlpnL+8W
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f06ff94acfso482395ad.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282102; x=1797886902; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bcsVf1nd1yrZw1mcDAofjnA4GacOX96hACGczh/UOn8=;
        b=qlpnL+8WWT8MnXOJbFKNO+bPcuHOcUxqtQ6mvr3qyLQYsKyRm9EcM+ZTtvglZy/Y5C
         GGiGCqVkBpizd9TcUwYRkzn1lU+JXCHhsEkEZt2qxb4Gw17Fp93qMPMt5L7+CaEFgykx
         HNfCHIvBNT7KwHTLGC296cZx4vCxT/nfGBc3fUSGupwVHprsuN7ANIqeLMUe75wEFXeG
         FmjtBr7HOFEkCsO8T81itjWPhWekjItzGSrzRVkA3dsOZezF4eVUEpDY5Z8KwvgXtyEn
         VMycrZlPtK/b+NxrMoHKmy90YL+jkre5PgE3fzXePA9H8fueiwh4+oN2xSy0TIbwT1ke
         YhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282102; x=1797886902;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bcsVf1nd1yrZw1mcDAofjnA4GacOX96hACGczh/UOn8=;
        b=dGULNHMoS7aMJgGZ+AYxoWrq7KyKBTeDy3RR5D4tPto8zHnpJRWHWGhzETJmw0FZPo
         /X3seAuD5sccIAEeahpNISt9x14VHnxsktRr0NSyhKSUvYCcCpU0PU/GaHcnmr8Tg/G9
         m5S+1zBElhhV9WPBT9UQ0f7MyLm6llPnQEQmw65/ATc8IR9ng9JSABLjDrhFUJ98KgbA
         EBoDqkjoHLvNykHRWa3O1Sf38AHicfUZETM4MLCu0YxBpdgoH/QkxtUN8kbdgvOVuLgj
         iySex7gfART+FeiExBE6gL7lKLzrAjC27d1NiSidQMwAsUqzpoK0jdq4ai3AdD7SbsHS
         R7pw==
X-Forwarded-Encrypted: i=1; AL+hErEgu3low6z9D1FQBvyFlwvFlu5hFF3vMif/tSxVS0DChrWlOCwlgMt4pKV0K36UoOOorBcGXwOTS/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8esfmoV592tgt4iYKii1GL7S3ufOzQfmxsKv7Pym81yR1SDGM
	9+fB3Ruyke85Pretq5A/wA9mFDCcYmy5Hq4/m0f9oYSqqJ85v0fdPH3CKN67VmutdAV/mnbcQ1d
	Tb6BvmEuVAC7CzLytKvmFCGqdRyYYAS6oKWQE
X-Gm-Gg: AZFdTZe91qHuj+02c/MXYj+k8sv5UDYKYUaVpYCcCJ3ETHCRiyu/tqWJRoMnwZxkFPR
	6cBvbpj9U5X8/l1doil5bL30qrnH720ZhxgeTkVNdCnj6xjr/SsYTogxETO5FZd1cHO/D8WFNS2
	deCtFt7dni8mlEG2QxkrEqm3946b7DbKhHlYLLAoHp5ERG3Plfd7zUMguFQvNhZD5EaSfrQCEWr
	zLHLR0lBySMehEENMDwMwrde1EeOfu9FnuO0U/h9pvx4YX1U8yA1DZfQAmwGIXP/tcPolQGmyjW
	aNINfbd487/QLkIrpM7qTiKZz+LMpnU/5Jk6cy8zpp2KUTbbeFhmNr0OtHL0Uj5AInNn/b4XVaa
	VzC7O/nu9K5K/0ijCvw4T/wte7OXI33+GFdWIFS0=
X-Received: by 2002:a17:903:2ac4:b0:2f0:3618:f170 with SMTP id d9443c01a7336-2f5047d640emr506705ad.66.1797282101446;
        Mon, 14 Dec 2026 13:01:41 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b30b5555sm3502125ad.23.2026.12.14.13.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:41 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 25AA33416AD;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 08/23] NFS: document write congestion control and
 nfs_congestion_kb
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-8-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-8-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209131.3021263.14331967912615212976.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=736;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=PMKzu7uvTVquGOZqckZ+Gxkg3HtXfOOvbv7REEAaD60=;
 b=2AnaG1X+nedTks2TNgd7waFrzlCTeoyQbrY+vAir9LZPp7owizLKKQhJUE9ryhpmI+n7VeF3Q
 ho3IeosK2IlBXascjVLAj3MUQZ9aXmmnrYD9mWXj453np75H6X+tT3v
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:14 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> nfs_congestion_kb has never been documented, and the previous patches
> changed what it means. It used to bound the number of pages under
> writeback per mount, which made it a bound on memory pinned by NFS
> writeback. It now bounds the bytes in WRITE RPCs outstanding to each
> nfs_client, and each pNFS data server has its own nfs_client. With
> pNFS the total in flight can reach (number of data servers) times the
> limit, so the sysctl now sets a per-server queue depth; the VM's dirty
> limits still bound the total.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
