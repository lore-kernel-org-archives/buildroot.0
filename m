Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136B7606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CClUv7re;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A+yrchTk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BC9260A82;
	Tue, 22 Dec 2026 17:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gwrcU4smFj1C; Tue, 22 Dec 2026 17:45:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69A4B60A69
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961535;
	b=CN7DW6f0kijERhKnHo3P8zqcBj04EzNKDMIiLyPbOvpYszEDMRfytdzMkH/xfNZDjTgY
	 ACtjTVQQ4z42lB9uoSvdPgCR6Fd3yqiBx5b/2A123IXRndIxvDNJYdMwroBUEiH1WKsvk
	 SBgBr3yypg7PGnue46P+Cct197uTylARXYHW2gpt635da/f5DI/Juag8Ah5Nt3QEK4Dz8
	 rKJ/cjJ74+UNSbk8QH3tRJtv2IYXQuvWtUzNDaOGTD19/CynS7Zuz87uZpxT6gLMchHG5
	 snczzpLgvikEP/yjwO5Wqhhx7ImnsbusqjaDIdp7lH9d9ewNmN1ZRClytNgWxPLRCbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NFPwcuE4bLmHY9vEi/eATtia8vV7d/wxTHJRbg85eTc=;
	b=q5louca1E3THj98CoqnUzL0jM01hzJvsbn4eVQToDuoGqCYoT0hB0QyLS0GVcu47k3dC
	 phpU1KPSUgvfhcgvy6vit3/WB8Px1FUYmDZHsG1bqTGJGaZfPiGQXizm0ljQZlYLzkb2A
	 j6RPs9XCcxZhqqD5JWf64CK/LoHoLF88AERpRnjPlMR67XZeOCH39NCNXZ6dAWD7xulny
	 Ke3BAbVxf2MbZikg4Gmw5bhmLI0uVDWaAunUuN2vdAu5Ui8CmSY1hQqWi8/kFH3O6BY9G
	 BCo1Ts1rG1O3/VQ2Vn19ajQi3ga6a5CO5H/YxPVqugtbn6M59BXCv9BYzXnxO3t6xgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961535;
	bh=NFPwcuE4bLmHY9vEi/eATtia8vV7d/wxTHJRbg85eTc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CClUv7re/6zGjcGfwG9zDYFE00PeeX1Eun8eL+umep+unaqxYllMV/AAVCr1HoDw3
	 waQJTOk3UnaHM3jqFRRGxDllEP4kBC60mY1aGhWgdzMcTQVFCdTK7gQ3I7ikSuuuc6
	 9YPzUSv3nLr8rZ9mSgoGPJkpE+EGx4IayXH3BgvmmFq+oqlwogcxul2It4yiSHzgOh
	 gUE3KOGr3+fblS8v+9BjxHBZcRRazZFXaXYHBf+XO6Ogg+EjsIS7REs+occ8j+7Hc8
	 HA5FjlwHD0HlLHYKXAwruD11DDL/9chxM+49UevmoqO/oNg+T4iNL5Jl8mxAaGjk3Y
	 PfOw43YRTzAhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69A4B60A69;
	Tue, 22 Dec 2026 17:45:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 85DBDD31
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6C02940149
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zLT9DZNv7bNn for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 910C1400C8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=A+yrchTk
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 910C1400C8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:26 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vQxQITkW4Wdg3vQxeFWe; Tue, 22 Dec 2026 18:45:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961524; bh=Ej3oW/bGUAOFXf9KCWEkdvIFXc/GvNTzA65RJwcRFbY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=A+yrchTkc1GKWFEBo2Udc402oDjdLsw3Z8020wYQJZcRGZ1p5gYtxrBt0CyC9w6NM
 3i1WiyUy2wD/By/EUNOMf5p+fOi2RyinJOZSKnZkzMAeLlUEtdWPdMtdFnkntnJOq/
 BXQT8JQuyd3lE04VEheZc1bNybe+KbRVL1TvB61qZlMILWFqv6acJHQfAmOL0VhV02
 9daKP2H7ttsZw1NRaFdR3WNhNSHZcuUa4n9eGAbTLEoDC7qYGi9F2JAQeEie2Pedh+
 5pmUrZJGg66XTZPR+1lrQA3p2it5r52L+B49WoEul/ixepwuO7MZlbmeUhDdbNYL3r
 L3q8LK3OjB8TA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:24 +0100
Message-ID: <179796149623.934420.13741242542932064392@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261014211049.490297-1-yegorslists@gmail.com>
References: <20261014211049.490297-1-yegorslists@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDoCIMeKOaSb8PgvteaN709jUx9oEDg1o4lhWuZH/MMcr7QiXik9IvITH7XOtT4in5fvBpfdsG36QFHLtYd0Y1ONLZuxj7n3Kc7dDIcNzoShLE9Y2UfZ
 lIOLbYZb0QN5wfFaS3Zu1gdHuOjn/3fwtXfQzJHsQWabU8j7yNk9Jk6/8PAaeIsHWVlmqcOWhK7cHdfKLXenzJT6EZrpD3ClEF88GU+rFiIpbAwFBuJIchTc
 Ah9wVmXYigVTKl2mW64oO0d9mfIBZTZEM52/aPzGvzPWhPDyx8i2RvuOqbF7YwOO089R8k70KqTiwaCvcBiQPg==
Subject: Re: [Buildroot] [PATCH v2 1/3] package/python-zlmdb: select python3
 zlib support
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

Hi Yegor,

> +	select BR2_PACKAGE_PYTHON3_ZLIB # runtime

I checked zlmdb 23.1.1 and confirmed the unconditional import of zlib in
_pmap.py. With the first two patches applied, olddefconfig enables
BR2_PACKAGE_PYTHON3_ZLIB when I select python-zlmdb. This makes sense as
a separate fix for stable branches.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
