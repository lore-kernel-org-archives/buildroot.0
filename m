Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D026D606A32F
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 13:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ndLszHo+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A860F605EF;
	Tue,  8 Dec 2026 13:14:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DoroRhZPMqKh; Tue,  8 Dec 2026 13:14:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 474C76061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796735687;
	b=fDLymlukmwl1DXw4DvIYZqE3dhm7uajl1c7J9YF10S9CHUSc8qxbhE1A8IT/UYrz0elO
	 64ytZJbba4QmviMshaYXJ4nDEdu54djGzeMmRWmvQrXl/W1fYfUfP8bkn+NEPfLRJznlL
	 5WNN8oieprWLqxVEqM540cFV20/svnJ98ri+RbnYiczouFyYnDUoqn6EMB9trL0B/mZYj
	 BgE0NZyipUz3Mx28R6Sjkmu/O16pIrlgPgQU3Dl0IItRMgouvUn9Sgqp5koI6XUrO112h
	 mqQCRjZ8S8rQLpmchCuzttkcdyE8/MiAztEwefd+0rqchD7pFPhnR8mcSU9iDp5c+Ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796735687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=meTaz0rRLjlZIHPDwpCmoug0GFzIYPvCg13qZ08Vs3E=;
	b=EQjgwh8LClLPwjjqQokphZZYp1nc0a5mt/WB468qJCl91HrOBEO1q1FPrcNLAnZiCKk5
	 B0j3iqzkho2oPUEsDbuF/UwUedBxrzt0L/8cgU0Kd//xh//Arjy/To1jriaRdbVi//I8/
	 FqNySmsP4uIzPTaiC15ZuRiu3NOAAnKy8bH/+9v4Nmf43J9HOgtgPa1jo9pJM8GK8EuOH
	 Vtdzvnm4JxaMRHGv2PSA22odeFxI8m2Od6hYTWsd/WDfzGxnzVBo55St3daqHoFWfyRWY
	 2FI8kdbtutexdDWUVOSHk7AAocBY688TZIUcuD1bCg6vUOqf+e1dn0DY03RSLZ0qEhQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796735687;
	bh=meTaz0rRLjlZIHPDwpCmoug0GFzIYPvCg13qZ08Vs3E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ndLszHo+X6N2imC5KaM4ZUGpdkW2yO6QJXI/lAJHM4eC9YU9CsrSLnPeMV5KWwnkr
	 Ec0B5HUbBMXDDn6aoVVXe9w3fnsYqFViLegcZwpig4vfBQHZkpA2vZLMmhfNB3UWI2
	 eZUoA6rqDIFesLSzOE7ZnNyUuwLYbki45HvScjmIrdK3wlcK0AitreQj/3bI6TIOkF
	 N0JepKIxl9zTFZGBmNLMyQW+a6tTxLqg8+vsmmsv2XH06DBZJArOw97qaD6QVW5QUf
	 U6uiZApLugCyqhckrzjiCjYxISPX2a0LTHsbL/pohovBTuInpFuq3cVJLlLRj6cGDf
	 xhHz6XvI8CdPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 474C76061C;
	Tue,  8 Dec 2026 13:14:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BC40137D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:14:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B2E81400F1
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:14:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZV8Djq7SDWdU for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 13:14:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F03C9400AD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F03C9400AD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:14:44 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 0B5F22C852C3;
 Tue, 08 Dec 2026 14:14:41 +0100 (CET)
Message-ID: <3a5aad97-fd4f-4678-a417-fd7a1d7aa939@bubu1.eu>
Date: Tue, 8 Dec 2026 14:14:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, =?UTF-8?Q?Herv=C3=A9_Codina?=
 <herve.codina@bootlin.com>, Nicolas Carrier <nicolas.carrier@orolia.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Romain Naour
 <romain.naour@gmail.com>, "Yann E . MORIN" <yann.morin@orange.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>,
 Jim Reinhart <jimr@tekvox.com>, James Autry <jautry@tekvox.com>,
 Matthew Maron <matthewm@tekvox.com>
References: <20231001163629.2635480-1-giulio.benetti@benettiengineering.com>
 <20261121170456.3252494-1-angelo.compagnucci@gmail.com>
Content-Language: en-US
In-Reply-To: <20261121170456.3252494-1-angelo.compagnucci@gmail.com>
Subject: Re: [Buildroot] [PATCH v7] package/apache: add option to disable
 server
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

Hi Angelo, Giulio,

On 11/21/26 18:04, Angelo Compagnucci wrote:
> From: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
> 
> Other packages (e.g. mongoose) can use htdigest and htpasswd, but those
> are only available with apache.
> 
> We don't want to build the whole apache server just for those tools, so
> we add an option to disable the server; it is enabled by default for
> legacy purposes (so that existing (def)configs still work).
> 
> However, there is no way to tell the apache buildsystem to only build
> those two tools, so we have to provide custom build and install
> commands.
> 
> Cc: Jim Reinhart <jimr@tekvox.com>
> Cc: James Autry <jautry@tekvox.com>
> Cc: Matthew Maron <matthewm@tekvox.com>
> Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
> Co-authored-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
I've applied this to master with the following changes:

* gating the "External Apache Modules" menu visibility behind 
BR2_PACKAGE_APACHE_DAEMON, otherwise an empty menu is shown when the 
daemon is not selected.
* moving the apache selinux policy selection into the daemon block. The 
policy is only relevant if you actually have the daemon, so it makes no 
sense to install it with just the tools.

Thanks for your contribution!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
