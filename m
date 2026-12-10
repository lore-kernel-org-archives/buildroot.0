Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EEF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 13:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DrqFmYMw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=mj8DbhP+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3EBF81F2F;
	Thu, 10 Dec 2026 13:39:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ib6Ba23ayu12; Thu, 10 Dec 2026 13:39:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DECFB81F18
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796909977;
	b=dyMw+DEBpKDB0jkkS7N+LX7DLG/rwd/lxhOlb+vlryF7C1tgsEp5Ursa5cdpin1q+NTX
	 BhUzzbEaMq2pvPbdkWwXhBUJW3lg9YhAVrOm8zhDAEA/WonNZlgqoEu00iJIwl9cJf2Ag
	 Mwluz6wNw6K4zSbDyu6MmauFtmAmghMJ90zMBqrQFEYHMp78aXGxTU6+1Uo8uoJ2Bu8Av
	 e42+CPI7+chpHIZsde9XrHrWvzrj6HnH4xQQx4n6I9Z69T4438kSMByJlzIRRpJEYt9lM
	 aNyl8lFVhCTkQAOF2gvnLi95K3EfhG/e2JsICRyTtxJEbblj6jpku/ti4JTAFYGKesA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796909977;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MJscBmIw3xqHT7FCTeb4dXMFo47KAsX84mEFtUq9/hA=;
	b=c+bahvrJUduggTJpr+sXwp9nab8Okvo9iO4JD5M5Y0kAPvI+OCBPplhDQg/Gz15wLsfI
	 6MJERti/3SHE3ZdXG/iXPngZA58fE4KkxZ/tXTfazy9sCmXojbrCr3LSBO5oONg0MmDnO
	 aaXiFfnno79YCZJeFxDdDwpJJx84jW8h9aLLLoHpEXikD0hkIiDRjlS4bIsks9jDBwGwP
	 wl2pSiGw59nlzQa1JN4JmBm0FY+PyLBVdp9W54X/Giu4SaIaA3ZR3PyfHeyHAiUSuurXQ
	 aIJ/5tzVH9mR1wfxYnxGcPYOAUl39ASR+VyRACLCs5qIhcLrs0ElPZBUagtKT3S2xFA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=mj8DbhP+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796909977;
	bh=MJscBmIw3xqHT7FCTeb4dXMFo47KAsX84mEFtUq9/hA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=DrqFmYMw+/1+7jvkweHD2cVpDqcU4WbR+/EOHxNiABsqcsQag91aUPvov2rnnYm1g
	 6aOawExS3eLf51wzqX8cWrKvRUMxdxaTtAtrpH69T+X5llzsIeDvFC5PUVxMBpsekg
	 g+d2BwfXCqVnQfxK+daWgZli1BA6FLrCb//O6tM8Z5thUioRyrmeezxoxFPpIpfLPa
	 wl2048qBX86Z2SQLXcyWIlkYnCwVmDi1BiheoDceOUqr7JlQMANfBK1hQaWeCr7j6W
	 V2dK7fwZCyect2gcQdqDXv7+glUCc8pe6BJp6W9fA1gyuc7LhAWOvV8CjjFcEv9U69
	 y1DaVwZ8X6dpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DECFB81F18;
	Thu, 10 Dec 2026 13:39:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 279C72FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 13:39:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0D36381F18
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 13:39:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmQrvpJL9V3i for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 13:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2427281F0B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mj8DbhP+
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2427281F0B
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 13:39:33 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so3033050a12.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 05:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796909972; x=1797514772; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pOfqf2AB4wy+Kt6DXLFGp/sYk7PrSltpQHSg8mGDDIg=;
 b=mj8DbhP+8J/5BbD8v4AgkJqOQwRhMFfWJycJ8AEC7gFsFkcAfLCqdY6zaazyNPU8Vs
 PDQmn/PdDCzQfhJjhADVDVq3jj/uU85DQzsPDE6ZTG/tIU/Nfg4KxuHCcKz7ASe4rprb
 sxw8E+WmNCgdxlYsU8g1OatdAY81lCZBoK7GxQQdIzWVs6zEWwkZd0mN6cjuaor19HM/
 7NKrwigf1SNRWm0fNjIGsZ+636Fll5v9UHtDK9NWoNvTGAtmtFn71NMS6jIFeL+tM7av
 F/srGV7OfPQBkZZtQbpEpqfCBFbP90AemX8Lshyz8mALWpXvX1YrwrkeGspeYlpjC/OC
 4NTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796909972; x=1797514772;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pOfqf2AB4wy+Kt6DXLFGp/sYk7PrSltpQHSg8mGDDIg=;
 b=K3MDfQL5LMQFkjNM4l4OPZORCeuENPxoEFnryOYYQZ8+29kZvGBRmLILJvTbdFov8n
 xDu6ZxGhfjgYMJBPne9a3Om/IRnD7Vfpk6VPsCRwIErpsEqHG5hMh0i2/5j+aLPlD0J1
 GP7Ts0oz0+O/yT7x0++lkVowqueV00zXCPo0fY/6J0PnwjHpHp7gDlBOzP2qWEdBAMXR
 qzdobZFGUrod/D3fIhiXog8abfNP4t0JbX3F84DgPOodkbEkq77R4hvfVBakAaoTXHFI
 iL9HZ8DLbtkqZQqpj9RLM+MvGHCk8flTUhaYo8yOJygeT0l6vM9qiNAi7/Tm/NDVi/7k
 kg9A==
X-Gm-Message-State: AB4q+uE/LyTJvNab4jlpXM/lMk6Y9rx7uRmlDYuJjA2/zXNPjmEAnmz0
 sk31ccpD9LfRaOhdRKNs5TZq2YHyY05EHKEjTAapQlvgjvnbUCpbEyTujj8aZw==
X-Gm-Gg: AZFdTZdns/rrKir1Iuij3o1Q3lQhjgGLg1OPgpcbgU5kHSO1JeAs7h41VHYSlKbL57W
 SgGD1dvnrxOxlw8m7OqIcYVbvDXS59axD4xiS6yt5w7kcPZzOzBzvuMZnyh9JdkDJ+NzJ4mYpa5
 FHBhdbN1ZyAzBVuTPAckjKioZZXNBVho0DjnA8BEghw4ishAVpWxI0574/uIKYMzQFSxMpybsA1
 F5BZ45Wz7II12WDBE1fOKjDv3LSFVrd4HDMC0Xxm2o7uneHOhTuhVHsDgjVQafqtpm9mRIySz2D
 SwkZuv+PslaJFq1pEpufVn0HTzdEx3hz47J/sYoIO7VWh3IRiIbmrcfpgBBGI6Zqtmn8LI8z63P
 37yXB9WEHPxS93n5Wet5uEyOz13jn3iFA5FUZhX3dMAXLmnttpzrp4/BZo6bBPM6xc0mCkKegeN
 vJTCZh8y2Pd66vo6EUuOjniZa3N/ZATEEWEo8RyJtvXK8VPmDNXKY66h8PGaoy9AqspxP0+BnSZ
 hFzMSuBYThMsGmnherJ5ABarbl8DbvR2W5r8Kszn2m+PM/65sdRO3S2a18fs9L97yI4+ipiqcAt
 5E+UqliPp6kLqX1b7r/Dbur3rYFTLm9YzoNrUlqokR99IQmUOiBJsWAqO9fTEVXIyZ5TZDsumy+
 ils+AY5B+
X-Received: by 2002:a05:6402:2395:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6be65f5ccf0mr2569900a12.40.1796909971440; 
 Thu, 10 Dec 2026 05:39:31 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be65e25416sm1773832a12.1.2026.12.10.05.39.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:39:30 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Pavel Bozhko <pavelboshko@gmail.com>
Date: Thu, 10 Dec 2026 14:39:30 +0100
Message-Id: <20261210133930.1082677-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209081431.10540-1-pavelboshko@gmail.com>
References: <20261209081431.10540-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/cpcd: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pavel,

On Wed, Dec 9, 2026 at 9:14 AM Pavel Bozhko <pavelboshko@gmail.com> wrote:
>
> CPCd is the Silicon Labs co-processor communication daemon. It lets
> several protocol stacks share one UART, SPI or SDIO link to a
> secondary processor, and installs the cpcd daemon together with
> libcpc.

Thanks for the package. I ran test-pkg -a on it:

- br-arm-basic and bootlin-x86-i686-musl fail to link
  (__stack_chk_fail, __stack_chk_fail_local) because CMakeLists.txt
  unconditionally adds -fstack-protector-strong. Could you add a patch
  dropping it, so that Buildroot's BR2_SSP_* setting applies instead?

- cpcd doesn't build with mbedtls 4.x (mbedtls/ecdh.h, ctr_drbg.h,
  entropy.h and gcm.h are private there), and Buildroot will eventually
  move to 4.x. Upstream has an ENABLE_ENCRYPTION option, and cpcd builds
  fine with it off. Could you make mbedtls optional instead of selecting
  it?

    ifeq ($(BR2_PACKAGE_MBEDTLS),y)
    CPCD_DEPENDENCIES += mbedtls
    CPCD_CONF_OPTS += -DENABLE_ENCRYPTION=ON
    else
    CPCD_CONF_OPTS += -DENABLE_ENCRYPTION=OFF
    endif

- Nit: the comment about the missing ARCHIVE destination explains the
  !BR2_STATIC_LIBS dependency, so it would fit better next to it in
  Config.in than above CPCD_INSTALL_STAGING.

(The aarch64-glibc-old failure is in mbedtls 3.6.7 itself, unrelated.)

(Review drafted with help from Claude.)

Regards,
Yegor
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
