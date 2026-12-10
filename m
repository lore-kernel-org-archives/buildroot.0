Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471C5606A696
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K284vWJD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZhxNciTc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 247176064F;
	Thu, 10 Dec 2026 16:26:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3HGMOR8icq9H; Thu, 10 Dec 2026 16:26:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A619E60B0F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796919962;
	b=XWG3JLdDpkxCGBuhS35ZIIcqF5V32bq2Bi2zgX8yvI0cM4jNKwpe6zVz9v72T0lou1Ym
	 uVSQjecG5JePQGczbLDhnFCGGg8ktNG9/dV5rYaWPtqCFHs141W+7KU22Z41x1tvCbFni
	 R15spajsT2DNvlA+FdaaaBJou8aSIHIyw7bmf/uyfWHvPcqMZ98Wjlkt/Yh4zZlPvH9yf
	 mN8sm9ilCWjOtzBVXXc36Do4IdTtq6mwMVLix61NCQmYnx62kfDHT3VfiW7n4OmoxkP5H
	 RUMAmFdZf5CIWxxsJXph5uJXOfEOWTbM7wjh++iA9hUqSdz5eE2gf7HXyMAVcVQ6mgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=df4lMSNiprlo0iWmZlsC45Gfh+5Zpt8a+/ZfutgayOM=;
	b=M+iiyTMa1noU2P9Rjl3BpL4hZfijRERuabkap7t8iX6l2b91nSHyVzakqgblU7PIgpAY
	 gPPGe2S6JLbhTxB+SY0g7PqmJIMqHODjHePde/BJki0BvDwSzW+PqxTRgO2Tzbnx5uMGj
	 t9/4/CBnmiNjR5WCSQt6CzihhNrYYJcdS3BD00V7KxBiFD5dG75PqhNvLjA5QshbxdIOx
	 u4cTzKTTvmSFW/M9av9pic+rMrmk/FOYVx305d1gHMEcJRVVBKp1A5DTj2hyY+vbIlXnh
	 W6xMYBJWOT74wZ5jLOnSy65Z2YSGN43NkhkcSmtSchxkNhDoKtK50teK/k1zgis7Vmw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796919962;
	bh=df4lMSNiprlo0iWmZlsC45Gfh+5Zpt8a+/ZfutgayOM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K284vWJDPbCE7HTcncJhT4pENlPm7kr0+kJiZ4AgFRWJrdDwhsixSn5xVWYZojxDI
	 /yLV17jMWwlRjf0I+pv5FMV0XkVZn2BRPzO22fVhTV6cp3XqC9AgzzfSOKtFtptLs6
	 NFvDLQ5mxj6Q3t61WJdkX24j0aeOzB38LUuBT139m7u7Gd/9iXt2R4xq7CwOernELy
	 OFSMh14gcQPE8fp+a+YwN//0qRx0uRgLQiYIcd8FI9SRCRWlzmX3A4uNtW3/2YCDL9
	 O2UryoUZ+YWaCwQrzhgElwfQ3MX3IzwKLZKVOUN5WpqzDog/vHkPdcZCNgkImO/UL1
	 hZeKObEdvlFWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A619E60B0F;
	Thu, 10 Dec 2026 16:26:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 568922FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:26:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C5E881FAC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:26:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IF8xEwFAit7q for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 272C481FA5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ZhxNciTc
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 272C481FA5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:25:59 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgxxxBYKZFYYXbgxxx4xp2; Thu, 10 Dec 2026 17:25:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796919957; bh=jYdILlH5143/Wj73gHyJJUzof5TKpLezAOA444DHKys=;
 h=From:To:Subject:Date:MIME-Version;
 b=ZhxNciTcAdFmRWWU+fiEwSN6iepQkaRoC/6V711IWK2TsHUOIG/Rm/qAUwDd/vC+S
 ub9CsHEB0yTIdtguLEyUPsYAzsNou05RaH/e8cyk37tKWZ9TOJP986cXRVbL1tZXO/
 4kFYpLpkL7Dzsgr2Fz8HuPPFMLm3Lr96zZ9Wkbb5wwA3Vp+TKqAp5IlFkx3lGy7QHJ
 2pc11qh0kYYHd7EyVGdDSScKAuxVklkhTzhpO6q6A5sn36S6uG7NgOkyuyMt7NXOh1
 pJilD9wUvAWx4/jCe14D56b008YaJEVV20Yxu8vHqUxZbXl5j8RdjJHoWZrkE5/SSD
 GnGm29PJkbuBQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Maxim Tarelov <tarelovma@yandex.ru>
Cc: buildroot@buildroot.org, Petr Vorel <petr.vorel@gmail.com>,
 Julien Olivain <ju.o@free.fr>
Date: Thu, 10 Dec 2026 17:25:57 +0100
Message-ID: <20261210162557.2062468-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260114192413.569151-1-tarelovma@yandex.ru>
References: <20260114192413.569151-1-tarelovma@yandex.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOJWeDqqs1Esya0oB/pnO7+bAhI74w39iynQPn05pdPNAj7lKX8eBjyh1fnPsG4EIA116pAYrBD5C77o83dCWaVgrvHkayrBgX16SZlYOeW55ZFYpOpi
 UesZWHrk8gHKpXzYItm28QImIVgv9tpf90eWfiWup2Vv/dEWSsNDtoi+SibBS5KlO8243AbQ9CMewszmT0E2Or7TXqaMiE8Ck+PnPFTEJJqMQw4Ls0Kjghbi
 kya72DE3BQiTt6Nr1f/EWrqWUbG6jzliU8egLUuFal/6LfIoFpkd3qcUFsGbIq8sGGkjp3l/qAzM1niIvnvpCg==
Subject: Re: [Buildroot] [PATCH 1/1] package/ltp-testsuite: kirk needs
 python3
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxim,

On 14/01/26, Maxim Tarelov wrote:
> +	select BR2_PACKAGE_PYTHON3

BR2_PACKAGE_PYTHON3 has its own dependencies:

  depends on BR2_USE_WCHAR
  depends on BR2_USE_MMU
  depends on BR2_TOOLCHAIN_HAS_THREADS # libffi
  depends on !BR2_STATIC_LIBS

which are not propagated here, so selecting it would give unmet
dependency warnings, and break with BR2_STATIC_LIBS=y.

I've checked this on current master in the Buildroot CI docker image,
x86_64 musl (Bootlin bleeding-edge) with BR2_STATIC_LIBS=y:

- master: LTP builds, no python3
- with your patch: kconfig reports twice

    WARNING: unmet direct dependencies detected for BR2_PACKAGE_PYTHON3

  forces BR2_PACKAGE_PYTHON3=y, and python3 then fails to build:

    x86_64-linux-gcc -shared -static Modules/arraymodule.o -o Modules/array.cpython-315.so
    ld: ... failed to set dynamic section sizes: bad value

On x86_64 glibc your patch builds, and kirk ("#!/usr/bin/env python3")
then finds /usr/bin/python3 on the target, so the runtime issue you
describe is real.

> +LTP_TESTSUITE_DEPENDENCIES += python3

python3 is only needed at runtime to run kirk, not to build LTP, so
it should not be a build dependency.

Also, as Petr already pointed out, kirk is primarily meant to be run
from a remote host, and individual tests can be run without any
runner, so making python3 mandatory for every LTP user is too heavy.
If running kirk on the target is needed, a dedicated sub-option
(e.g. BR2_PACKAGE_LTP_TESTSUITE_KIRK, depending on BR2_PACKAGE_PYTHON3
or selecting it with its dependencies propagated) would be the way to
go, or kirk could be removed from the target when python3 is not
enabled.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
