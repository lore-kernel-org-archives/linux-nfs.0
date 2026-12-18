Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615874;
	b=gFPT9wQc3Hxp5lsV491gt6vOgujfbEjlR6WO4vFS/8RUV9KQ6Sbh8p5gX14nQWbjnXDC
	 TZkDOwi4wdylwXVMuC78R3pm4mzKoq9T9MXdXZLUfThvZcCBYPE5KrXAi0TCCHlmGfJqZ
	 Uhio97pv5B2wisnp0ze208vBeHN4Qb8pb/sOr7UPd/Ep3esHWIn+sAVq/bEMCf86FqpJt
	 kG9UQtIG1wdAIJ/Us1jHNV2PWKtmKxwWx6bA5+iNgTjfrWGMSv4497oksL/VCaqT8Gzyu
	 2WQZuAAapWx8H2qhmf+yaj7Hiqv/WmlIPpVoB85POgNXIT4FI4pLqZNjnWfy2d4zE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TGUEzFalzgj8p0M28IfJ77ec9213Hh7CuOMFDgQtdUc=;
	b=FsFugAAPrtBI31xrfR/XeI62tAMd2uzFhESL6VsrwHa8tws3yfZLoUzTMVERyeJJlFs9
	 Zkh1ltFRai6zu+UM6vwKdCUNApTrFUP5ucxPo+JqPRpqaxg27opCpV7olQ3UA56xlpyoS
	 p1i7zaFPMRjWUBZbDIoH8unhWL7Tr93+r+LAv7ImmbD0oLUXLssDw5MgkZjH5TXgbrYjv
	 JD6yaE5Pajd1EAuwLR6eEr4ANSjyyDBdm6l+Oux5qSELgoXnRryJwsxP19cautVOSu03m
	 0gETB8az83FSFO2goCUZW0s3cFMnCyffGi6UXAwWKbeLTIFyXf2u6yx1+oJHry7NX1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=sdxbhr3G;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F85606A32E
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 17:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F85606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=sdxbhr3G
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1164547a91.2
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 09:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797615872; x=1798220672; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TGUEzFalzgj8p0M28IfJ77ec9213Hh7CuOMFDgQtdUc=;
        b=sdxbhr3GUNQC36WIAjmsknuVKR3tCCqrOVKNTYvEznEyguXzIJ8AbsqgvQRZZ+mK62
         uryJrVOGBzmsbAiERPnxvF6DeslowCRD3D8WiWujUeUSQ2VGHiG2cu0Ip/UMRWAwn0Ol
         HpA8ZbwJ6LZg63a6nnD4G0efiyafySVRZhQx+oBS9BkgpITesDQm/oIrG1RLkrlZZK6b
         8eu+5jPdDGAFm4n89w1d3oHf2U1+L0ip+mj88d0H6PJKhn46wH4kE+xQdOpVo3g/jPZJ
         UXXC6A2s2kfL2+tRGj92VwdEGw3UMWRqZIWNpuCke9EItUpgfsdBxz3UFO5vhwn7I/UC
         Vlpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615872; x=1798220672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGUEzFalzgj8p0M28IfJ77ec9213Hh7CuOMFDgQtdUc=;
        b=FL0IN4D9mgszNSNRJhEfJChR2Yt/L1Mfam9OedWOhwEBAT/XpnfCT4vMoceRU7ybUL
         brjwWI6HBfHj7gFSWbElY41wG2qwiN1YYCj0HBgmMnzAT5EqWayaThVc9gbTeOLXYbX+
         gLUXCgC6l+u3GKmorL+UXEr7HrTuCr9yWjULD+W9TwFsFRWLmn5JRKNhthP44pXBRV+o
         eeqxrnM/w69cdW4/YxOhDWIL5TiyeICWRTie1+xOqpszoo7EqeA7+wa4LRFH47Me8czB
         i6sU0GTWNKRCLByp+1L6utAyptim1EnRlmzjLvJmZ5hmQj270DaY2wfJELmj8ESH2Bbf
         5Alg==
X-Forwarded-Encrypted: i=1; AL+hErGb02+F9RdAOWrxztk5QaLNwj7+2ZmTQIC4W+pqINMDkD349Fkj2xg+m2U039oiyjfvd2Pa3uSykFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnwPXfUDf96AeQ4LFL3AP7nohXpP0Fe1elxozh1w6srWMyJ9Ez
	id/rpkc/NgHpLT50UQoUvya055o27sHgi2z2khN5nUNfQkIDXnThEWpMzvBXoECWJdq6eGKguhH
	y6MUQoP1GL+YuMhpYXfHIm3IDRn4aQ8OuibMO
X-Gm-Gg: AZFdTZcT4f0OofA3bE4+X+CELcrQ+aRzuOP8SWbqlbnBhpt8/nD0p6j/UOI6WiQhbh9
	qaz9JxMmNZ2QPHM8oZBLfprFookEw9MK/iR0mmTP4VGPjzkkYRS0Wb7iXh3lC3Zxo6sa7oS8LGh
	0LxUU+3AAhcSCNHXwl9lBEUq0aJhnEpqX6xipNtIRcw6eCJ7AR2GwEN7GGyslXIRWPv812TFxFm
	njKKbbv+73OiRISWFP47KGvkU2sYbpr0eX2hQiIGz1KD+fKti0zxEAPB5RTX2Zi7f1tv5Y4luce
	5BOcar24P/itfNKxR520SH186Cxrx01KRlS4yd4dj8slChVxZ3iVEDhghOocmDbEVcxHM6etcvS
	VlJt11qUSWRnXX8/yoca744f/FxTyU8CkOmS//I+mOwoW5cyqWA==
X-Received: by 2002:a17:90b:39a5:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b98f6ad5d7mr2354838a91.37.1797615872440;
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98910dea7sm549640a91.0.2026.12.18.09.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 9E663340213;
	Fri, 18 Dec 2026 09:44:01 -0800 (PST)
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
Subject: Re: [PATCH v3 04/26] NFS: move write congestion state to struct
 nfs_client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261218-nfs-write-congestion-v3-4-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
 <20261218-nfs-write-congestion-v3-4-1da701b0b38a@kernel.org>
Date: Fri, 18 Dec 2026 17:43:58 +0000
Message-Id: <179761583895.1466430.10325004154898303589.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615841; l=784;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=71+YQ9E1FZvZTHp55fo7kPLvOtlyuX+NVKlMlf9K5c4=;
 b=f5tjv7xqpWQ8xz6xgj6mvg1nf1pWUKvsrUvRK3RJtJdf4twpegjiwOWY3SwBMiJKTN/smRLSv
 sIaciKyECDFBGQ/qZNLlKYRPFh8ehRmdlNU57y6PIqjFXER4KkYS7r6
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 18 Dec 2026 07:46:13 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> The write congestion count, flag and waitqueue live in struct
> nfs_server, one per superblock. Two mounts of the same server get
> separate nfs_server structs that share one nfs_client and one RPC
> transport, yet each gets a full nfs_congestion_kb budget, so the
> effective limit on a server grows with the number of mounts.
> 
> Move the state into a struct nfs_write_congestion embedded in struct
> nfs_client, so that every mount sharing a client shares the budget.
> This also gives pNFS data server clients a place for their own state,
> which a later patch uses.
> 
> [...]

Tested-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
