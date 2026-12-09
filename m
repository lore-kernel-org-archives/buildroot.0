Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927E7606A32D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 12:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RxpOXXwf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 629D0404F7;
	Wed,  9 Dec 2026 12:32:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Srhr_nB2be5; Wed,  9 Dec 2026 12:32:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8AD20404E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796819547;
	b=GxCE6/6Kxam8BvfMCH09/QVTCQIXWar5BTD5HPDy7lwJ30NCq7YHbGcy5hlzVwFOf4lG
	 YjzERsRCtaXP5fRxViJvQvTupWTlK8fDT2QkYv3IOEYw6q2FDaB0tCRiERszYdMZBumei
	 klXj5LF2peLi4J0rTWTMWZNVEiaLSJbs/qYBjRP01L6nKG7LTtOpLaZKr73Qjb9J7degq
	 5NeI24ydl1OuKEM5E9FhtbjQioSgTHB47YqVfzSXbFUIbE43XgB+MrSCZAWRmU3YmP4+s
	 4YfNiUftnk/A3ePP+eq/VX7CPRHKI7s1AEBfoCkxO4/5gOv3RIrDWFMDZM1izJHSOsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=OIELyW3DcAEGveR4Udyg51G7kABX2lOVDwY54ykckjY=;
	b=ps176gesgBlLnXBW9ZKi428tYNLkk63wMcZSP4KJurJfUwPdacRd+EUpUN+HEsUB5syj
	 QS7giomJil98snrHuJzONKLcugNd9dQNkBGAl5NFCpcGSnPwIfp7Uh6ifgZb0egQX8jGD
	 prQr8sykQrzTnlAIEB5v4B2S/QhAA+3byzLdERJ+UeHc/F8StIa/E7gIFwRIhNfPEEBoY
	 5RHiEthp+I18Jogliwgq6+Dlrg819zb3m55tgmq3DWrppDyka63RCRU88RGArUMTyBaRv
	 PKxLU9uaDPswppGNIYplXlBlGy4XQr85zaXMkiM2fF+PwC+m9w/27uE/jE6PlnZqQoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796819547;
	bh=OIELyW3DcAEGveR4Udyg51G7kABX2lOVDwY54ykckjY=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=RxpOXXwfv8ogFL543Q6Nbq8cJOw/W64pXPf/UWJBGVfdt9k+GhWJ7lUlWCuZApfZp
	 OAoka/2e3GRAE04Gk3d8UP897grUlOKAcZrxD1DzJQ85/qpBVphu+pYlGBa1CjaxOL
	 UBn9Y23IzF2k2DwC8aRFsxWkl46r+odEU6cS4rklhUvlojqOdzBY3YzgoVkngVSJph
	 0jqnMZmegFopdmcHW7t7TF8w+9ZDIUevxGfP0S7pfpAcafX/PCKMFTBz26zLx5uIWu
	 51G8PBYBwhUAGxbiT51N+GNlpBukB/61Uiu6y4rtKI+poAzGSaPd4UM1QTwznO9LUO
	 wt/8YrIoHredA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AD20404E8;
	Wed,  9 Dec 2026 12:32:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A0BED372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:32:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 850D36084E
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:32:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k0P6Wq6tB7cP for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 12:32:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BC16360828
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BC16360828
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:32:25 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 51BFA2C8344D;
 Wed, 09 Dec 2026 13:32:23 +0100 (CET)
Message-ID: <45d4083a-1341-4bb7-a457-6d553847a393@bubu1.eu>
Date: Wed, 9 Dec 2026 13:32:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 buildroot@buildroot.org
References: <20260308111218.1119529-1-chakrabortyshubham66@gmail.com>
Content-Language: en-US
In-Reply-To: <20260308111218.1119529-1-chakrabortyshubham66@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/libcgroup: bump version to 3.2.0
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 3/8/26 12:12, Shubham Chakraborty wrote:
> This release fixes the musl build error in test-pkg with bootlinx86_64-musl.
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> ---
I've extended the commit log mentioning the release notes and why the 
systemd dependency is added in the same patch. Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
