Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8ACB606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jvZmmDL6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7661B80FA2;
	Sun,  6 Dec 2026 15:07:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5skIQCzWvJB3; Sun,  6 Dec 2026 15:07:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98D6B80F9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569631;
	b=TmFOPfFvKaVA+NbufjsJsDr9syMZMkIQ472xZdY7RDvAyrhuFf30jjmeoB9vleFuiR9C
	 r7rerYmVTqbO4tTIQRPyD9dNEDuxN1yQ1maeSQptbbhDCHWdAc005j78VpV3stIvAaCKC
	 AGooE+wkFxgDmt8FffHr1A5AxKBt3D2H5rnTowr9yHSJyd95kkvjDQ8zzf7dMJcWSEv2L
	 00TPp3VY+fAd24NaORzrAYEHd9BHcri93EOuJAOZPJxY3caDh+Z64drpJgJr0jnoYzF/l
	 g/K/nFqvZIPMfLqHsQoH4D5dEEeApBlXRuyQYgBThsTOrFdW/xCOfkonsMVaOxrYI8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569631;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=ItL4Rjvd24168+E8ATBrK0m45y1fzHsST3xNHJFUREE=;
	b=lonWTZJUEiBbMHojkbYs3P8gqvHbcrAmNg1nfZQu9UExncCoxq9lqUD208gcyVtBS8ed
	 DIgNUDJiQC85ksVklZNaWGeTOhkVMkCH8Roy3Slpk1YZ/ZhlEFWyA0663HYYC2JtWSAb1
	 4cqygEbS3OmFa4djE6+wh46hgKplHyesqphm/qtp8A2Tnn3Q/3lJrjJgAhJs5OTPV0s31
	 9MRHdiRLzyrpj8gQLr++Nf65NgaJyiwOxarI4/GqUbl6OJ04zn+pqx8q9gllEnMegSRiG
	 dF3Dl1LBjdST6uFQbcetwPAS6vhVlIT07w6wj76Dk5TrXiAYmcnhKaCx+kkj/HXWOfg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569631;
	bh=ItL4Rjvd24168+E8ATBrK0m45y1fzHsST3xNHJFUREE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jvZmmDL6g+ybtToutqOES6SEPev8I5gm/akgeGj+jzVBIOs91/CJpm09gD6JToyuI
	 7f2e3Tkxwx2XW2WaZoe+uuKUjWc7xKwmJLa562GoQ+NvO4ErUIp1sfYUmvB13ZSe99
	 ///Mp0WmUFLlenNrtgRk7+2gurNvEVPv99pl9h8oHTY2qEFezNV3Q8XM3hNgks22cd
	 vtL+fJ1HYmze6eD9PeULkVNXrXA0wXIlDQHBI+bG8WwsNYrE9touHn9mEFqON5iMSc
	 R2BdUm1oeZ+gdT+N8TqOEEoPufaJFqmmrekzwv+Kuj5kkx8NbPLSA9VIJIZLlqjoXV
	 /2Ee1OwkqlHUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98D6B80F9F;
	Sun,  6 Dec 2026 15:07:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D6A9F36A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:07:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C865160613
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:07:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cham12eXJmoE for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:07:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4651E60612
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4651E60612
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:07:08 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D27D22C82745;
 Sun, 06 Dec 2026 16:07:06 +0100 (CET)
Message-ID: <96339e76-efb9-41ab-af29-e7438c50c307@bubu1.eu>
Date: Sun, 6 Dec 2026 16:07:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Paul Elder <paul.elder@ideasonboard.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 1/9] package/raw2rgbpnm: disable -Werror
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

Hi Guilio,

On 12/5/26 19:02, Giulio Benetti wrote:
> raw2rgbpnm enables the werror meson option by default, which breaks the
> build on 32-bit architectures where long and unsigned int have the same
> size:
> 
> ../raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
> 
> Pass -Dwerror=false to fix the build failure.

I think it would be nicer to fix this upstream instead. Afaics this is 
in new-ish code on a project actively being worked on (again). Can you 
submit a fix for this upstream (and a buildroot backport of that perhaps)?

> 
> Fixes:
> https://autobuild.buildroot.org/results/800/8008fbc421bee58be3e180b118710be2c0fe1f3a/
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---

I've marked this as "changes requested" for now.

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
