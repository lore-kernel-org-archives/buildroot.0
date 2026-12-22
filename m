Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59820606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=plQbtLtW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BGdJUfu3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E787960B14;
	Tue, 22 Dec 2026 22:54:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3cB8UlstDiPY; Tue, 22 Dec 2026 22:54:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E77A60AD1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980041;
	b=DD1SMddP0jiHu2jMEgN5TKHILqdwuQVIv1Jse/AdCMGvH6w6SDDSqd8R54ojgALBwrg4
	 InHcDWT5TaVa4dT0gHJZWR0berRBmVun0WrBU/cettpCUFuMQ0vSvS37nh/+Yjlis7Fkc
	 pO2U3P0FnNT/ZGuu0D5n7JiQsnw3oz60AlN0ReHO9K1rWDTFuOPSq8xSDoWHzx8bdyk/X
	 tppgy7H7E/lULOJDG5ONNwltxv+/acsWK6zAdev71VG2s0KjLMeJ3m4x5UYVMHj+Y/A2F
	 bkaF0iwiMyAZlZ/kc1ubCrHYKaFDSWqvsNPODTRoVlSESmeP4CQLPXi1Jp/nn2DijXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980041;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4cYzzAd2S4jn3lfHVBLgRiQ8aRbWnNRq8RekroTnJZM=;
	b=mW6ZBA3XY2IEuOcwcP4ZOWxr22g6YtkWq0JxLlQ80d7sDFO0FFX4J971wpwjjZHrfGR0
	 eb5d8SObfun2A8uZocHZm0MMCAVOKvFb4D83iE24SLZ/K7FZihCVP3E9iJR4QV9ijRBUy
	 RuxPhM4YmuGLKSwSUe8KmZoVHVGFXrZ83ElXGH8ofh04NcwoFASiLAR/ZuO08PpWy3Y+f
	 9idwLcJuburR11t7iVfzMJjTtN424bWlNqEOZxH+wYvxGMGfZVLxxdrt0UEaG6toWJD6p
	 O0aAid65p2dwl0vUqkzGe3Mn4QyUYeMtAlHN9A+05RZYljfM+ZgHIlsCS0lquUysVMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980041;
	bh=4cYzzAd2S4jn3lfHVBLgRiQ8aRbWnNRq8RekroTnJZM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=plQbtLtWscEa++fAEYyFfvncpjWINmLzJRRlYfg4eevNvubmbwp4B6s6tb7XY9lGN
	 orI0rIkkL2CwpywgzsnZuCI5gv+dEgOLvknJpkL/1vHUz6wlEvdEzZKtQb9x/WG6jg
	 DXDMdv1bvaO6fU4YxLEBzfHOoX1vQvLRxKqBKgHcqzoqR7YVj2BKk7FTEEL/C9Sj54
	 hiJRmFth3fl8Qntp+rbCc8MbfPgmypLHKzMtsN1I4v9HZYXUK5PgQXpiiPoGsbpCbL
	 1Ep4PxLlNja0125F1C5otnGtZoPlgm2KvQ4o1FB3Y+6q97erkY5LpP4raasY0JFDPw
	 QYHwKs7wqCDDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E77A60AD1;
	Tue, 22 Dec 2026 22:54:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA329352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DC46280DB1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OtvN-n2M2OiU for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05AA980CDE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=BGdJUfu3
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 05AA980CDE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8k0xSCz3W4Wdg8k0xf53k; Tue, 22 Dec 2026 23:53:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980037; bh=uOvspnUlBHefUForXFlUU6eV86LY8OolruQ2E8mgYko=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=BGdJUfu3SHzbY7msbChbRQ/jj5bE2TWQ65eDmtWRJMtOB1yq04QhJAybEvATUhKYC
 HqcSjkk/lSYU9rXv6iAqYZhXz7TP8GkqkHKkxFB6hgykx6Odr6RoFrn+chZ8LrEusD
 ztRDRB4Ssi/fLHzUS7eARG2wcEMtJ3EzOctpI0S7/5W4l/+TKsTWPs5R7SilLNXQCW
 IfMG+UxrerquFxMtAGiIDzyYJByd3XH3lq5dMFrCLdjeOtKq9kVdHjnhKmFu0cD/m5
 0u2Tna5eM8GA5rMoaVrIMJtrmQb2skBli/iVASp1mnW3UpGItpA4T6JsgzhAMjs23Y
 eod2G6tUvvAew==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Quentin Schulz <foss+buildroot@0leil.net>
Cc: buildroot@buildroot.org, Danomi Manchego <danomimanchego123@gmail.com>,
 Gregory Dymarek <gregd72002@gmail.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 23:53:56 +0100
Message-ID: <20261222225356.1491142-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260306-libwebsockets-zlib-opt-v2-1-d8e99f01d2cd@cherry.de>
References: <20260306-libwebsockets-zlib-opt-v2-1-d8e99f01d2cd@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEe2Aa4a3dNHzcYLPnxxFRggu/oirh/XwB7TH8MNMEF1mTE63+k1Vq79VNUa+laZfBGbp27HYPxA2s/ZpNXTJ0ldQNpbLL1XhI5UqEUFicf0ceW2FCn4
 pHW9JgbOhJrLk70QF7OfFJ8+CWaARKUe9rDgTDbLdVaQ13mq/5+h0Z3rBGZBnf5oJilPxz7WVay/hAt2W1862IP6o5oaCfgUlsR7DbvX5LLk3Rbb0rSHfyO7
 ktKlC7EuH286tJl38XfZ+bkAqqk+wrrNjznyQoqFQ5ibVGUGWL0Ry1LBDwWxHRKI8ms+LQfV1S2u5PPi9o1PclTUBpzX0kay2KMXclPAxk6l0JDjuHCw3jJu
 965OnQfZ+IWS1lV5YSAnqcLZlLGP1zmY0Al9M4f4dRkXvNcqOuh9gfzukXIpVFJjWEmfbuIe
Subject: Re: [Buildroot] [PATCH v2] package/libwebsockets: make websocket
 extension support optional
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

On 06/03/2026, Quentin Schulz wrote:
> This adds a new Kconfig knob to disable websocket extension support but
> have it enabled by default, for backward-compatibility purposes as it
> was enabled by default before this commit.

Build tested on top of current master (033496e3b6), bootlin-armv7-glibc,
libwebsockets 4.4.1:

 - master: libwebsockets.so.23 1158604 bytes, NEEDED libz.so.1
 - patch, option enabled (default): identical to master
 - patch, option disabled: 1141212 bytes, no libz.so.1 in NEEDED and
   no libz in the target, LWS_WITHOUT_EXTENSIONS:BOOL=ON in
   CMakeCache.txt

so ~17KiB as you wrote. Of the reverse dependencies, ttyd selects
zlib by itself, mosquitto and janus-gateway don't use zlib directly,
so nothing relies on the select being in libwebsockets.

Only one thing in the help text:

> +	  Enable websocket extension support.
> +
> +	  This slightly reduces the library size (~17KiB) and removes
> +	  the zlib dependency (~92KiB for libz shared library).

read right after "Enable ...", it says that enabling the option
reduces the size. Something like "Disabling this slightly reduces
..." would avoid the confusion. Maybe it can be fixed while applying.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
