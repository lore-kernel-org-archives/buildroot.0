Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB9C606A334
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NmqhEmkn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EFCDE810AE;
	Tue,  8 Dec 2026 20:48:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSNoZs10DXDL; Tue,  8 Dec 2026 20:48:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19B6781036
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796762883;
	b=rN/wHOnWpy7pSBrx17l2Z6LY3/XoPfkyZ4T5tfu3phEGowBf/T+2H+eTmdlxzH7pwCQR
	 yMwLLVkQIDw1h31zWF18VO+o6ZD6yM3knU3HWq3Cqrd+e8a69Xqn9+yjFx+mJX5CtJGqE
	 Khg7Nhqv1VnbTxQ3nZ9x6pdTdF4+Ol7ngHuM5U9PeKx/iMVb4Kb3f/YFAT255V1EKPKTD
	 mSIr9UKLdMLD0kH1R6cLPZYutjtEk5QaceqCDnk/wWfjoQBzvQ1Y21nixhAWTyoFO2lM2
	 NxToSx1Kcv7tbAft+b823bDEBhO1SsSWvyak0/7mXW7QLhCzGqaWh86VTu9bpVoImfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762883;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=9N6nhPO5wbCR5Bi2mI+RhtoT6qM799uc0VDtGz4/87Q=;
	b=kzCTNbAF/ZQ334qXuKq6G4CQQ6pJCwjPQV27TtLS13wCj38ALDcVy/+IPPrwo0pc6DLN
	 hmB0azI15X9+76SbioVkE7smUapIpx0qpvNcMkNhsf47w612HKr4CxJu8dFsGa2k56q2n
	 Hr2Kub1KJ/Dqhaw+Rg1K+0A7eZgvmQPA+rjBPJFkvZLZGzfN1aGNzOMJJiC9c7xGNXWXk
	 /SPSuH/q8tp3P4zKL8dwDlUfJDMH5YKjmDsP8OHJropuLbFCtwKu3Eo23tT8i3eTw9BC7
	 t8X+7c/q56wPya4CmB8U0KEapxyPhiVTeg3zT8SSZLDcTqiOhstvBgrU9ef31LCvPzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796762883;
	bh=9N6nhPO5wbCR5Bi2mI+RhtoT6qM799uc0VDtGz4/87Q=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NmqhEmkn5CR1Aak8cBMKuHHHWEvoPr0ZVTYS8QisG5DLyfhnnY/i9L5NGWOB5cSxi
	 F5NV2pkIdvmL7qeU2V9A/8M/xwW1HiJlXG0YgYlHh/z5SzGaFg2tNv4fuOXz9rkAqF
	 EybnUb3R23ggjxscCVQW/dw8YYO6Ojw4HGruA2LKoOvlJ/PFja8FOdazlEFqjZ887S
	 gBxVWfwrszTf14PgGuAn/U3dYGGWo8JbDYnVmKZH090f5Dhb7B3yW52nn5tfqBmBTb
	 faBjzp15JBQ0WQK+q+ZHeFTQIj6d/BeEs1eA4VH1BhuixByOdEG2IxzeBImEYMHmnL
	 mS46lOCHBtQNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19B6781036;
	Tue,  8 Dec 2026 20:48:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 447031C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:48:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3663F81036
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:48:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jEVZmuwRz_Ou for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:48:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 37ADB80FB9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 37ADB80FB9
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:47:59 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id DA35C5FFA3;
 Tue,  8 Dec 2026 21:47:55 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 08 Dec 2026 21:47:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:47:54 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261208080335.3655755-1-bernd@kuhls.net>
References: <20261208080335.3655755-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <e5aa63fee8c90b179af994ce2bd9039c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/intel-mediadriver: bump version
 to 26.4.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 09:03, Bernd Kuhls wrote:
> https://github.com/intel/media-driver/releases/tag/intel-media-26.4.4
> 
> Removed patch which is not needed anymore due to upstream commit
> https://github.com/intel/media-driver/commit/56a34b35e26e99a4cc18f8c72a84218c9d96dca4
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
