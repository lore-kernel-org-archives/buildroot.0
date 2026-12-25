Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93963606A327
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TLQEXDwj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 664E6406C4;
	Fri, 25 Dec 2026 13:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eDVxuScBgA-y; Fri, 25 Dec 2026 13:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 25A6340526
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798205683;
	b=Y+qmdqireVCGRNBabxP9iEOo40hRy277uOCSXogQ3I0BW+ZiBysPhUARcjlRUOmsgEYR
	 mgvRnptgtUJ740hFTLXVNabmD7+QtNeX+opfc9erq0QqVHThITJcf3fZFJdXngb1tWWJ3
	 Drg7ExJ5K3gtoIRqS2WGc86K2McAO80R9y+hKZMXL+7FU/KG80I6vGJaTRZYsp4++UEyB
	 wYsxAElmF20ywG8XDdO8NpD+DqDWKwxm6j8ZKlwFxkiX54FUzbE0eka86AsiWydsBDx3z
	 zvwXNYHfOFHZxgQwb2Mr1M6IcyLGI0ZhwPlq1xNIn9xpucL0b85qau/aErCfpi5sKDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798205683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Wab23sRKfCQVBvRyUk+O1fn2EKRfAvMizsZGjjq/pv0=;
	b=gYIEsxDYZECd2lRtkM6OZLk3CEm4Gji41lhzuYBabzYf0xb2Pd/2x43GkkWtgFTCdQ5c
	 qo/g0GupGP7CYeVGUKMTg4YXlvBDRk1AP84L5yKpa0HrRJxc3MJHoVR4XaD5JgdoXT3TV
	 7bqBS9T0ozmJ7F4Qp4mG/6i7KWzTliI4adsEpZpREUp0VFPEkViw8n/N8y+aLnYBXQcPl
	 assSoRIVg3THwIjdinhIjt0Q83joaF1ASbRpXsdEUerDkCjO2EEpjAy2UmJeYmdlMGZQv
	 fYy2u1GdxNfPwkLE/kdyiRUGR1iDTXxkq4IaO1rejAIOf5mTilqQfe35+sNP0Q/cU8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798205683;
	bh=Wab23sRKfCQVBvRyUk+O1fn2EKRfAvMizsZGjjq/pv0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TLQEXDwj0Ng5w87/JQqhq3mWvgygqdz2tRX8vN3hPbeUuaScJIuUgO0fUmlPUy0yQ
	 /K9DRK/Gw3KbEhpsGz2D454yJu6Ko7gHrMlzc0Z6bfr0d3WS0snS6JpuCQn4yhEImh
	 WkCE3reZDOgkSVyEb/iKaE9YJHGs/s9pzJiMztE514V88/IZrt6AOuYSEGYG7oL8f0
	 IR7x9pvzblXtzJLqUwwx7pVH8W1r0xlkGZDC/7KjjN/MJVOw/Qq/JDJq74caKBIqgV
	 bQHzXBTHFWF2oqD1lVztrGjqHSvhLMOEVkV0lWbUqZInrteSm+9hRCxhXXWiGEGpVV
	 gZekKVMq/DOvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25A6340526;
	Fri, 25 Dec 2026 13:34:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12B96389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:34:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2F606063A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fvRHAxwhXUby for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BB20760631
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB20760631
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:34:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0476E1A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:34:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BF8F5602EC;
 Fri, 25 Dec 2026 13:34:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4678A11550051; Fri, 25 Dec 2026 14:34:32 +0100 (CET)
Date: Fri, 25 Dec 2026 14:34:31 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jean Burgat <jeanburgat33@gmail.com>
Message-ID: <ay5w0emBMv2UmGFM@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <e454c4e414573a5f5980ab867120d04fd3e3a59e.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <e454c4e414573a5f5980ab867120d04fd3e3a59e.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 7/9] package/openfpgaloader: fix build with
 uClibc-ng
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:17:27PM +0100, Giulio Benetti wrote:
> The bswap_32 macro expands to __bswap_32, which conflicts with the
> inline function already provided by uClibc-ng. Rename the local helper
> in the Gowin driver.
> 
> Fixes:
> https://autobuild.buildroot.org/results/9c799549bbfaf3042a0b7bb134bba76d3a065740
> 
> Fixes: bdccb251a2d6 ("package/openfpgaloader: bump version to 1.0.0")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master after updating the Upstream: to point to the final
merged commit, now that your PR was merged.

Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
