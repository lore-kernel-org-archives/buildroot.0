Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6319D606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 16:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OkseTJRN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E14980E4A;
	Fri, 11 Dec 2026 16:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RN2RF9rEOt1x; Fri, 11 Dec 2026 16:58:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5908980D3E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008290;
	b=iXAV/Pz3CR3B7zGpqG96pAv+Tv384agGEnUlhTPTgoJyMbE6lEaMv5qF4oJGNNiCiN0C
	 MrDOmtxsVHXW+x6TSgADc9xEN/u99V7OcmRTXvB35W/HjXXhkBYJ7pUVj3lVRBN+r4p05
	 Lvd8SzrnVrHMQVVHpbJSHqoC2fn8+P8OFyKeiW9W0UtD73NhgGBo2cynu6Yu/Pi8VoTp1
	 2SZmPHwIcpNsM42smQQ6le6II7pC3aYtZZlw8iEa3Tzq6btu0WQL6T7gQD/u336pyXXix
	 4xCFFZTT0TO+JqTcxlnkONdTAEKb35OyVuqktKaQw6a5z+HorHhO+hp9e5Bk5jIO0KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=x7MTor/hhn/JLyh+9GEYvHm7lHnFNhSCiUcZnM3kZgo=;
	b=q5zI69/USj8pRojBv123XMsX3UslpwcT7cswXBlmHOzK9/keKtuzlVMhfBwYUIjN9Nf3
	 VN7Kz5e62tp/shHGlezo4U3BDftXHBE7H75+aGcBriqc+yEqsVuc1TSja+FlJRVNbjFWH
	 uKHi4xLO6VP/yLVOqYYV1vjjYEGVqLQLtRX9/Yq3ijeRvAmIXEye3oAtXJHhNlkdEmE1n
	 v1N+550lZFH87c2d4htOyjrPJTj2DHdontVg6cmGQ8HFiqSCMG0aJ2EIoFH9AnK8BFLW2
	 3dgrn0mlKpkIFD0DcSSaz2HCWu4zR6o00Gt59A9/kQHBmxOB5oLJv0B/ipXJNdLgrOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797008290;
	bh=x7MTor/hhn/JLyh+9GEYvHm7lHnFNhSCiUcZnM3kZgo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OkseTJRNQ/FTas5v9TlynWgoC9PpcGm5A+gMTCGeC8IOeLDmuMqcKXFLjUjbs/IBJ
	 qoge0OaWMxzRhC/luWQinozjqNkyisBu80upqx/a+3PyaJo2aD0okobeHOV278Vxiw
	 GC7qCGsZJKz/F2WAobE6ayU+f7G7Yjn+xggPq64OGJdaQgopGFPAm4wyRBFUjSEGkz
	 A9IoXEBKs4sQzh5W3U+wZfh+J5Yb9kQPB9adxTI5hos58BszV/Srk8HEbtfmVVUjmi
	 addorhLOnal3+dm2c2gRnH2WvW4tIgvgO4h8mInPo3hg2vG0MDIYzm6RE8EVpPaA2k
	 akm8vq688tTRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5908980D3E;
	Fri, 11 Dec 2026 16:58:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 77923364
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 16:58:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5DD9A80E0C
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 16:58:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p55eq7ko4zMx for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 16:58:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B5D180C9F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B5D180C9F
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 16:58:06 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 13FDE2C8567E;
 Fri, 11 Dec 2026 17:58:04 +0100 (CET)
Message-ID: <7afd0b0c-b928-42f6-af88-f1573a31f546@bubu1.eu>
Date: Fri, 11 Dec 2026 17:58:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org
Cc: Simon Ruepp <ruepp.simon@mailbox.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
References: <20240724085442.134872-1-ruepp.simon@mailbox.org>
 <20261123210232.3715643-1-angelo.compagnucci@gmail.com>
Content-Language: en-US
In-Reply-To: <20261123210232.3715643-1-angelo.compagnucci@gmail.com>
Subject: Re: [Buildroot] [PATCH v2] package/qt5/qt53d: fix compilation error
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/23/26 22:02, Angelo Compagnucci wrote:
> Hi Simon,
> 
> On 24/07/24 10:54, Simon Ruepp wrote:
>> Compiling the qt53d package currently fails since the required
>> source files of the assimp library are missing.
> 
> I think this patch can be dropped. The build failure was fixed another
> way: qt53d now always builds without assimp support, in 11e380fb03
> ("package/qt5/qt53d: always disable assimp support"), after
> bc1a1dfece and 79b13f6e67 found that neither Buildroot's assimp nor
> the bundled one built.
> 
> With assimp disabled, the extra download is not used.
> 
> Not Applicable: https://patchwork.buildroot.org/project/buildroot/patch/20240724085442.134872-1-ruepp.simon@mailbox.org/
Thanks, marked it that way now. Also closed the gitlab issue we still 
had open for this: 
https://gitlab.com/buildroot.org/buildroot/-/work_items/22

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
