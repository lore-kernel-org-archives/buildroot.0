Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD64606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UTJjjMIN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB0B4606BF;
	Tue, 29 Dec 2026 10:44:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VnuHWvPUyaiw; Tue, 29 Dec 2026 10:44:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C52CC606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798541090;
	b=Y/TIOzOjTnfpMqebewR7TNTMgBQDUc4qEpUWixEQSyt8jYWN0VjKYmSxXAd4sclmOWn1
	 2KhiFr3WdHe6fAuRll7xh37WindrlfyBChRIBDLyleHpglrGSXoI6ynahzDMX/Q/t7im6
	 EkDD9m+kPQrEuKBSVVsZvjXAeURofYbsHOASYMGhW0kS+9ljKubN/FFEzB0har3MQbWXK
	 C8dgD5kMtmoVdL1zCdfP+FC6kCtwhHwZ1yXJfxtxmbZ7dhtJoD3XFzjKj9dFMHFwYMpOz
	 i3/WK8EPtio+RGczARhVph0DNaUKOFmnx5K0r8qySYTGO8fo6dF8oWFwRQKaC2ok25w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798541090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=7TUrXhUWKRD5zrvCByVJa8037sv82BQ/lnhfwkhDJy8=;
	b=WN6/FODY/PwYF4pSeu8XJzVLCitJNFxO0T/uc4MlY5kOfGJbdZ9YHWtqZTSroxuRVgkH
	 ULtTea5zpnLgeQRf5pKuwEhNqMrTS4hReGSOvSi6vSChpKppdJFo46GV3+J27Er1lDb1/
	 IBkyYUDT4liT/blsH3x6qp3pXhbIIDI1Al+R/C7m50wX6FBfeOx66B22cx8d/79fYTXKL
	 gDon9o7KPI8olxt5lSGrDaRHLanFYIAbLwQSHaRk5uGxikguLFsL8O5fq5CXqy4m/u9z2
	 G000HpXqoaNfwP1PkpPxRMwoxBmjLT54TvtScUQzohHfpmQpsY/YImRDiF0dLgRFA4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798541090;
	bh=7TUrXhUWKRD5zrvCByVJa8037sv82BQ/lnhfwkhDJy8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UTJjjMIN1/AW2zM1rNud2pcGsiE7LEpU0+T550wQ29QjVxR/ZmmXf9HmJcVNdahFf
	 QU/0IAF1yJfUHN2yUTqZT4sNjsPsNYdez+7ZDOhKB2vA81DALedbj3ZZQmSvFjN6MP
	 /ZRwQxkJtnkeftOMdVXQcx9eIbErKlhIEYBohsCOgjiHJ243nLYNDD4Y5yHoQLr+d8
	 pLrwi2bsSAw2pDZub3qXAj3lk3R3R/XT2f8H37oJiU2tdnV5hCvitRt2HoR++wCMFc
	 Eul2cP0UN743a3iOazlkAc3GsqGzA705eRQK/0k4R1sqtHm7PhTAG02ojErHBX4Tfy
	 kOylzV2BPFM8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C52CC606C2;
	Tue, 29 Dec 2026 10:44:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F6381A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:44:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 91105606C8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:44:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y4M0RwsNBaP0 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:44:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5D9C4606BF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5D9C4606BF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:44:46 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 89EDF2C85740;
 Tue, 29 Dec 2026 11:44:44 +0100 (CET)
Message-ID: <93ed176b-711f-4fd7-a761-8efd81d3c0c0@bubu1.eu>
Date: Tue, 29 Dec 2026 11:44:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
References: <20261212161336.2260154-1-buildroot@bubu1.eu>
 <azOAvFJhmJJF8Up4@windsurf>
Content-Language: en-US
In-Reply-To: <azOAvFJhmJJF8Up4@windsurf>
Subject: Re: [Buildroot] [PATCH] package/tar: install rmt into /usr/libexec
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:43, Thomas Petazzoni wrote:
> On Sat, Dec 12, 2026 at 05:13:35PM +0100, Marcus Hoffmann via buildroot wrote:
>> Rmt is tar's remote magnetic tape server. By default it gets installed
>> into $(libexecdir) which ends up as /libexec/ in buildroot. (Due to us
>> passing --exec-prefix=/ because we want tar in /bin, not /usr/bin).
>>
>> Use tar's documented configure variable to put it into the correct place
>> in /usr/libexec.
>>
>>  From tar's configure --help:
>>    DEFAULT_RMT_DIR
>>      Define full file name of the directory where to install 'rmt'.
>>      (default: $(libexecdir))
>>
>> Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/13
>> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
> 
> Applied to master, thanks! That being said, is installing rmt really
> useful in the context of Buildroot?

Probably not. But from what I remember, I checked the size and it was 
like 10kb or something trivial like that (and if you have full tar that 
should be irrelevant) and there's no official option to not install it. 
So it seemed easiest to install it correctly, instead of into a wrong 
location. :shrug:

Marcus

> 
> Best regards,
> 
> Thomas Petazzoni

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
