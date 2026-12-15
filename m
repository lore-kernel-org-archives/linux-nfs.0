Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335886;
	b=B8pvm++d8cskd9CE2qUCf3eHGCtZlbzZr1sF5IcPRKf826pKgkQD+1sxfY6PbPvdiUc4
	 9tOB0FNm/wOlId2Bnj4Cs1G8pMayEnPLfnpVKvYjc+cJ22pNYGzLfVbB4mU021zJEVdI0
	 SC0zmaciN3xYqOWaC4CLT5R2uNmrBzXCFovNECZuKqeiqZlDGGHuHIO8QLYIcxwCbo3Lu
	 6pBI/cWY7DAYs7tVeYk/FG+g/TpZeQO2Z1snexSEDoQMADOaTgj+kZp0c91slyx3cjNh/
	 4x2gv0Fa7oTRjQr/mTROA6gcy9oYUVfngoTSu13+hogOYdQjskvHZT6RwwW4eQTZEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335886;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	b=0A/QtoToYlmaP7UHhhrqHfwDqE+EygQ915CYsctd5dVSU7KieGh/cumEAx5KsIk41huK
	 wx4/Jg3++tJlsu/bluTBlZ/qH+gRTlBMSPF1IZPlFQjBaiXr2P+3A/5z7CbZm/lMOoKlh
	 xTkNBZi56aye0nPTGJKwEuJEiDLVC6DlyHugC6Yu8CuFym1xaLxqTllb6DwejLPZTBRgB
	 0uYZ+9LbHYOJrpDgfNnwIv3Jc0jL/9hrnsQpenUxEYN8f8IpQ/r1z8hpAmoT/CNKKtVQ6
	 r+5xqbdaRDaIbwgbPFuNe1FHRII8fQhTf2kutEKwzyEftjpTjn32eSSIfC7kuTk4KGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR;
	arc=none smtp.remote-ip=198.54.127.153
Received: from out-2z4y-a153.jellyfish.systems (out-2z4y-a153.jellyfish.systems [198.54.127.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF30606A322
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF30606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jpbCN1317z6tkL;
	Tue, 15 Dec 2026 11:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797335878;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=hVOCOTFRO8fzvo0MntNSage5PAT95ima8RN1iVJ820+n7zLx7SHURfKi3mnaQVmYF
	 BLv99K35CwluJvYIuWZ2KNVvLtz5hLJQzH1R2O1s4eyrMkyFBfd2tjfg8ZgNf21vJL
	 /Own7IGC3kB2SYTdDUc67NiTPdDBF+s99xOUF0K3wYXouSZwQ12bCIBQH7CerAgbGn
	 79yIfrRqOwNW+Z4swYhf+abgbMunQKsCmunxkL1uuCn1dmpuw03hU/Nts8IPPOBtWO
	 aG70cyRL7ZTb4/PNcytb9yK9rvVlXGWlwyuyzZNQG09JXnxK7hOcsxZRKOmThXvjpx
	 QIDs9sDOWunQA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Jeff Layton <jlayton@kernel.org>, cel@kernel.org, alex.aring@gmail.com,
    viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, tytso@mit.edu,
    adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
    ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
    okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com,
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
    mjguzik@gmail.com, zhaogongyi@bytedance.com, hi@tychen.cc,
    linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org,
    linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/9] filelock: move nfsd's delegation bloom filters into file locking
In-Reply-To: <20261215081231.96219-2-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
    <20261215081231.96219-2-dennylin0707@gmail.com>
Date: Tue, 15 Dec 2026 20:57:50 +0900
Message-ID: <179733587047.496706.13511428046225938253@tychen.cc>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino),
> +			    inode->i_generation, inode->i_sb->s_dev);

I tried v5 on btrfs. Only the original got a recall, but the
snapshot copy hit deleg_blocked too. :) F_SETDELEG returned EAGAIN
on the copy and succeeded on a new file in the same snapshot.

The original and its copy share s_dev, i_ino and i_generation.
Their filehandles differ in root_objectid (256 vs 257 here).

I wonder if we can keep that distinction here.

Thanks,
Tianyi
