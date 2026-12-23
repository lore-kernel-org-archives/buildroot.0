Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112D2606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=buzxTjxv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ID2tu7ps
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFD0540B7C;
	Wed, 23 Dec 2026 21:26:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C8R0EszET6LS; Wed, 23 Dec 2026 21:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0A1F340B7D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061207;
	b=QBCGCpfWdalYIZj1990v++FPa6SkiXi0WUfUv5nVizzMZbqgHw0ffr5mUZiR/BbRoi2x
	 nbSn4XtsjWHlCucQ9NwHwLnBgSnI4d3DuQadF9DZzdEemyKaHLahsXAgMg9bnFQyB+OTS
	 QcIfDEmv0OlTMgWr/3Y2EiZSBlw7283gGXQI041JHeSxEX047F08Tx3JC90yAPQuFpfln
	 wd6yETpVAzIqx8SIo38EZSOH6NvRy4P+SlTZp3r3J46mF5ZnDTndPZOceoVSPiVyzQ6bn
	 Hv6WoaicuAlwpQIUTXVoXBS7GOvbvD709XYDWzYxV+wW03rEMK9ltk5laagN+rzyyqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aLFpfF21R3RWupr+ST5VS+p6e+UE4rqZg6Wjy3aLAv0=;
	b=tCokqnKbgJAEQF8vfWWPZ2yfCOfcH73JOQwrFOWsSxJZFuHt+8Trp1EjAtC1OoNSA2zy
	 eaHCU/h5XccR56lqFroJ8QXjwWipwR5oO9DCPLasmYQMpOPOmlqUgTcIFjdgwBacYqY04
	 VL+dGWVQ44Qdz35bAQpWF2Dtm8iqdFDHtym0ZabOET/mivYYuIrHWb8/6O9iU4HuYLsf9
	 lo3G5+dBuFeoWwb2mIOF+3nWbN5CRtNd8+ILTOZoev7yrxA2D3eqb7Ju67ujxPerR49jI
	 rwEgjNoRC2hzodPtjgQ/RIlK96f+dDEJFsS0BVfcCmS6oLtea5cak5+0q90pEyFbL1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061207;
	bh=aLFpfF21R3RWupr+ST5VS+p6e+UE4rqZg6Wjy3aLAv0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=buzxTjxvOEVBJiSjWTZOxS5d+cjGPrGA13KAW4SX8IWmEfqj9pj6JhFHVtxBbs0lc
	 vERskbKCFQu8kSbqAeTteCu0vkcMYCFnl12ILgYXaxfLLlNM1RVL5M9AJYWi7f2/t3
	 cD9WYjac8J5dvwR7ezgdThoesKzKooIQQhmGhaXxykbEfj1OaCTJgGEE+yA9eRSvih
	 eFPHuxVqPABzTgYcpMFk701LaIAV76geaAtjDAOOmGrLDWPwD3DORBAOVtnmcw0aEq
	 Tw8C8i8ctJZOMwRpFD9A4N4zAeFIu01PRadoNQSq1R8K0NuwIwmpamTCFApvQjA8fY
	 E7tQx1l5xmJwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A1F340B7D;
	Wed, 23 Dec 2026 21:26:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DDB1C2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C41E4809EE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hLpXDeRqZQ02 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ED7BE80994
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ID2tu7ps
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ED7BE80994
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTrAxSAksFSE1gTrAxPhsx; Wed, 23 Dec 2026 22:26:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061204; bh=NFbrVO65V2UcJ310dThhD8kJxMQRDYF1zFVh5ZznvoI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ID2tu7psFd+821DPYL6gKokozLlyBeOILFVCgnZ6bCfEWIuBtmRwph3d+0Y/Rub2m
 /Kw+PXUANGj7wOkSSLt9+xARs1cZnKMMDkjs7z7D4+zrvM8fC7N2sUEThF3UeRrgBx
 pTLcqB/1n5+Ylr8i3is8V6J/MovXZ2V+8jr1lFa7tnPyQJpWaeuGo0KECRwSJdlyD0
 nOvstCZzpHQqxxvK9oGyLuzFehTu2WsFijwYQFyfftxPJPhDa1UMzWB+xMc+cihkvl
 8SIS8f8ET7aHnBWllx6U82YFZi52YVC81Ym+hK3tlGI7MISWX3C55WU9zHwV8yjG/q
 lL40P4Rp3lx9w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261020101809.1246135-1-thomas.petazzoni@bootlin.com>
References: <20261020101809.1246135-1-thomas.petazzoni@bootlin.com>
Message-ID: <179806120458.1039469.12081094712857934197@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG4mTd+PSI9wbtzyJqVAtXHU4940fMK04qJIivJXpKiYVv5h3PK5ySxktiYTmhDfuGausQ1yJFu5tctp8rLprGMBoxJE91MCZ9hCAOAPa7GgmNFQ/U7r
 wj1W/P0Z2tFuzzH+yhy7QFI8hYmsXSZENeVzX1i4dPRP87pAYodjmsccm6ZrWzrRoHO+n4Ng98iinQ2356JQ7OdTnjUfcnuwNOVfRV60v2k3oP2n/hSjZ2B0
 7CQ7s1GJkYgH4xohLvUIo27gcYQFwvo0FNT9OAWQ06WVXDRa+gzLIoS1cIxfJYRB
Subject: Re: [Buildroot] [PATCH] package/hare: define XDG_CACHE_HOME to
 avoid writing to $(HOME)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +	XDG_CACHE_HOME="$(@D)/.cache" \

I built host-hare 0.26.3 for an x86-64 configuration in the reference CI
container. The build completed and I found the Hare cache under the
package build directory in .cache/hare/data.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
