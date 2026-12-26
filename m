Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C0F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E5F4OvU3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RcuGJrib
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4CB0480E5F;
	Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s0MreN_1aFL0; Sat, 26 Dec 2026 14:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 90BB180DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293897;
	b=CCWI4pzc117H7sVVjEFNWcfPvOzJvvYxmPgwiTZCOdxb0r1xJs+0RYoDT820R/2yVHOf
	 ro8hGw6xjvmRjXUjNoveI5cF4cMCr1atLfdOrCWK7dsb2i0sQT88eYsVUmOCJoPwIh6+Q
	 oK4hcPF0y8m42X0hKnBEyWD2EMsJAMZi0s620ZF28gBL924FYs01OgVp7dTKfqNxzfVB9
	 aU5RWJ2eaQaMS5HE4+/xEikWG+iUgVUwUvxars32tyX1SqChrdUjJjAwcL9CbeKwX6Lxs
	 JzQfv242ukz0NU/xfw74GCc7dq1PmsM+5ZmS/BHMDqwWGOWvVoNX6e4MWahqUaDYSug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ulGwPEjAomcan+cmboJQFIXfT/XRJ93VR6sTspHrqZg=;
	b=XpI1Ae2/i3xyNt7HUCtyLf9KngLISHCCfQfMePqeiS2Ffs6DPo0ueJhCqawP36ZSVWGd
	 8cPOtSC51QeanEh/0GaGypNjzdnDR2Z75dc3zG8Yhd4woyhLIHvng+/DZBp9oauLsDYKS
	 DxH7EY2DeVUuK8cIkwYSkv4C7LNtI3jqRL64v2yWSzIwFjl5k2DVek1+hx0pMhA28U0qD
	 RtRuWaiQyF0BmTJn4ZbBDCFEG4OqZZaljTPKHM2Wcg+jK8fvkMb5ZfMAG5BaZCRWR+7ui
	 Nenx5cKuYlAl+5YisI7FjHtLaCiKvZD8nzz19HWLs3VvLajnUWENcN8KsxsXWx4m7kQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293897;
	bh=ulGwPEjAomcan+cmboJQFIXfT/XRJ93VR6sTspHrqZg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E5F4OvU3t/nObCemXgQNuXR7fPKeLQFFVQROfdwZgK8qjguPuoKi+DrJ4GEfqRnSo
	 kse/08U8HaqP5Hp0C32xyfvUi68nzKmKoIrc4yIr94zPdlcOEVbL45A5R1WEShOi1T
	 r58Ho4vzDsazddorJWzULocli0y3hlBNs9AjP2xmg7b4OnlIo7eeiZHxVCe4xNb8KH
	 RKzJFAzowHLlxb4bMMjG43qmpLWvxzI2lFT/uI73aO/gX6Se9dUDkmrB39uQUjh7Kr
	 QfNPD7prdRv4TJASfKxIGg86wDq8SPvJGTpJv7/7jA76e2BNBWj3bkTMaGriBVEC75
	 2coJLTopmzGTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90BB180DE7;
	Sat, 26 Dec 2026 14:04:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11C07D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 03739400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ar1x8mQzINRL for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1F7E440082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RcuGJrib
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F7E440082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:54 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSOCx7W0Oct6mhSOExIJCm; Sat, 26 Dec 2026 15:04:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293894; bh=vajzOeQQGXp5QUV9TOtza2xArunq/s9dWFlq+5EDZmU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=RcuGJrib5jj2SifC8gkctMPxUAoFU6HJnjMobHdeWa7Rp+dzj8GCRwbs1YMSd+wAu
 KgB3J20SXBtBZAm1XAFaK87JRrrp9CHEMbHO1OMATITeQAkNumFW6GYmO5XgNSqVjX
 GRNWU0tOkLIxM1DE8y7BPhq1OvrxlAsZrE7QSzsvmqYjDIqIxVdK+IDflZ+xVbuik7
 GRYZCosQBOt6qa+kSYYnApMAQLxZg5b0A0kjb59sWXOxz+b2I6xin6KPhwr7gT6cd9
 STUtLO9Dm3oZz3cbAJVM8Jor/NRHnEA1fWDYgRR3k4ptEhqcLy+wc8uD+1Zq6Z7DuK
 I6JNPSzcyoTnw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, james.d.knight@live.com
In-Reply-To: <20261107163414.560896-4-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-4-angelo.compagnucci@gmail.com>
Message-ID: <179829389469.2885404.9837218882119334392@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG2OEzFlhXJS9k2RxtX3u+9n3idUN8Y0hQjnS/UliU1sHXUWSrOIkmrdAAc/L2UC4Lm1ebnLhbH3TKq235T3XIG+8ToQSXOkcQ9+mX62FOVXaJW03UEO
 whEhhPS/nh+j6tpw5/qiNvmzLdB2Il6XeZEws2iPF9L8je5s/Fu+oh2UmghVO08YaMS9H/3e82acSrQJVJ5ujF/EueXG3mL8WXvdZ6oNPn3xHs4oBcAI8K5U
 s8HpC2U2Uk2KuIhYXhy5rJY/tJt8kIA09tWJA9txVYVY3MO9MWsFbBYXl8FxMyhErmfLykcrRRe1/b+KJSK4Cg==
Subject: Re: [Buildroot] [PATCH v4 03/15] utils/check-package: remove
 hard-coded list from lib_config:Indent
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo, hi James,

> +# check-package Indent_ignore-menu-indent-below

I ran the Indent check on the four affected files before and after
the change. Both runs were clean.

I also tried the marker in a separate vendor/Config.in. It allowed
an indented menu and still caught a bool missing its leading tab.
That makes the exception usable outside the four hard-coded paths
without turning off the whole check.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
