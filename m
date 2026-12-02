Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6792A606A322
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 16:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aqwAds71
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 455C8809A7;
	Wed,  2 Dec 2026 16:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K4EcbUN_Tao0; Wed,  2 Dec 2026 16:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E701809BE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796230413;
	b=gu3GYtWk7qoRbZ2Ex4C/v+ONrLbW7RIljYCAXow3zzTjCIkkuZhzie7pExsprcU4lUJv
	 lVwIP/DZ3LSEuh8TfHETWS1tPFTnLCCVbNcyf4CCigYejlZHxn5mvSJTT0mXzuXlnsadh
	 FEEqqOzwiT7BTwOsylip3CLbhfqYzRAdVwFDvyMN2vNttURC9mjkSMLkWzkKd0vP0shSu
	 Ii95soiXUQzT7scZ7lQXNl+2r4SUQ+pK+lWNzLOuuKQV6Qpy1/1Kb3aEd9gmh6JJ5vVtc
	 iEUlOYtMacU6RyRKL8b6tNkDcAFTXHfd07invHaynpM0hAF1QylsFEuVXPD4HoORulA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=N7R8x6Ly4Bn3ieAnG2VM/jGWdU2HCP+0Ec2on4Z3YcE=;
	b=tICd/WG5vnjHP5cRtbQzaUAkV710qRStxoh69hqFudl2FslXJiuKz3v1FEvhuh60yD/o
	 XzECf3wb4JXA9Guxl28dRj40v5RCEvGF8SwjC1aieP5yNwmsT0Doww6EL46zsro5ojMb2
	 LJa9ySOHKYj6TvWgNuEq/E6JBs41jgUymdzUWU6kAEcugD/O+dRKwakKEH4uDpkronE61
	 iqqZCTXQKe1Lw7qgE8ylj516KkYyy1S5GdPcTqNG67s5dTSFMqzMdI+isxQARnsIFlLia
	 9497xUI72gGTiumnVL9peQgM2bsEgChi8gcqHBy49W2GjW/hvODYU02Hh5TialZyD6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796230413;
	bh=N7R8x6Ly4Bn3ieAnG2VM/jGWdU2HCP+0Ec2on4Z3YcE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aqwAds71dXZJrFAlLQz1Do29Ihlr6G/yRPg7Uywq3KR/BhVqy6zSwr/o5C2YKzmAQ
	 emtSvmRSE1XNxf5P9NLvSKA495zO4W/00FAAQ7vazoVWKbVZF8/ktBNsohddPo7xGI
	 bpnkBROlrJxSVH3zb+8s2Yxr2y314xbxmAhA6MyBGlxfeRCv4QuL7st0Vx8l2yEw96
	 ojdvl7+EZIWYY/Kf8NxaLyB4l72kCtugpI88oV42QFGCq+OKZ3V+guRnO5jxMJ8sae
	 LXAUOGSXf1EliMGyDZFfFhYidNOEPhP31jCs3l40KhmFhV7sSl6il6qjPlkn5Qr/Pz
	 hLBq6gF8gpPpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E701809BE;
	Wed,  2 Dec 2026 16:53:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DF063C0
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:53:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6D2CC400F5
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:53:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Td0ijr7RtXCH for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 16:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BB6D940012
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BB6D940012
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:53:30 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id CBFCC2C822CC;
 Wed, 02 Dec 2026 17:53:28 +0100 (CET)
Message-ID: <0b59f0eb-07eb-4525-8883-8a9588bec2c0@bubu1.eu>
Date: Wed, 2 Dec 2026 17:53:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Cc: Philippe Proulx <eeppeliteloop@gmail.com>
References: <20261201020116.1873731-24-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201020116.1873731-24-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-ipython: bump to version
 9.19.1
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 02:59, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Applied to next after adding links to release notes to the commit, 
thanks! (And an explanation about 9.19.1 being a change-less release).

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
