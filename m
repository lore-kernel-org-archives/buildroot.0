Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F656606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VcOZ1O2U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bm59D+11
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5846180FB3;
	Thu, 24 Dec 2026 14:04:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H9g1H69ACHnu; Thu, 24 Dec 2026 14:04:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9045680F52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121083;
	b=AZONPVGGWYqDrl+W3HrImH5UrRQcuyZwjVidkqgiMIEfHlKOIya7piG1T/eC/fVtika6
	 VhBC5Qp85/fYqOwaLCZc0oOPhuKOUHu5jMfDfND53loPvV2hLmOiGQuIHIy1egO5IzzYy
	 giDPoF7itnvSR+7MhSTOr85WpN8XHr/BtyBbOCtQVoVjAuxetoNdWcPIQrSz96VE8HD8i
	 u2RT+PpHIPgw6UXIX/0odF+W4/WqOvhUzX8PxgT3C+IhGvFKmxWn7LqNU3+ysVVDoazDO
	 i0VqFYihuuHaQAUIrf/L9rIK9Fvch8JReRcp2EH1gEyoC1jZ0PHwDG/D3gadW66ifGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121083;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=RsSTM5iYe5Ch/koWtEcpbo4FLPV/H/mTeuM0kbm6yo0=;
	b=ooQtih8ykCjZOl8JQL2grte3HisUk7dXTjRwUfBb9nqDNRiAX470pB4e9g3u5UI4uCsX
	 UKYRZ4A79OpyXMntWV9vbEp3Pstl/Gf6FJ6V/mGqgUh05DR33nL0C6SONs2gIz1d/kd/9
	 QqnQN7FaHRmoY8c42XpVpu2VpGv7SyePTiV3EHqDs9qYK07cdhWLwD8nroRT/wRGx1DHH
	 tkDXORklgA/hxWUU/h2B6s5koxRonWNEsdV0W++wW7xWqJyXy3ezyr4ffjoqXLHIKbrPr
	 BpUCbloM0MhztvMmoH+/Z1u8JDhVuGa0qfjL6NMDBWKmrAzrtjjlr8/KBvXoOIWf30w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bm59D+11;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121083;
	bh=RsSTM5iYe5Ch/koWtEcpbo4FLPV/H/mTeuM0kbm6yo0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VcOZ1O2UmdxWcvUhLP2zA2YwOscnf2zXxRHJTJIH6rRrzqdevBwQ7sHuFFEcjM1eu
	 g9q8XKZNwfcknFDKrU/p8QeKm75FUBDdIwE9t4GumyHRCq5iPSTjgSmvJetukiKfOX
	 Y41eG3etVvQzeO5wKWDT0dELkCQKuDiecrz3jJYtCEyWQiMfBjkWnpum0eGD5g+jUH
	 F/oIPrqq+v8zT4XEXkQsPlovF1B1lyYohQ5rTFeW0ClRFERMkhrKookN4qGkY3ipgZ
	 sfHOmpZC2ZSCV+ElGe/5Io5WwuMBo2RD+ybdsl8POzwpiG+n0LWYeyQDbj8eI8tUIv
	 0uTHU4mYP9bjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9045680F52;
	Thu, 24 Dec 2026 14:04:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B95E175
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9F9C580F72
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L5W1fv9FdAMF for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BE77480CB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bm59D+11
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BE77480CB1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQnxOoxciOfWgjQoxA8g4; Thu, 24 Dec 2026 15:04:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121074; bh=4IO8S62VERsi/8WsPyyaEipzuaowRhTM+FCEhzCGOBc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bm59D+11XmHy/RMhN5wsMkl6i2oqMABTIXiTxj6JBlWErehcuVQ6A4aXdnCLwrDIn
 Cs3gbvD8p31U0pyDgrDszq7ZW7nP7j7rryZPrAPfoxTdTpGBWboUqfgH42k7/t8zAs
 94JsatFrWJkOGY5K9ZB5ya/wHglr7rmj+WfwVmfGIsbtPs3NXZ+oSuwiHxwM7ZoSp/
 yBTrrIGV+hPX54JJxIjc+0nTATgjh95ApVn5s5ooo/fMCJCtTMxmR6Ou2EVYvwcM4I
 3yixRAMloAW7xCnAE3E8ArqA1FekFZWEKqpBxKVdkVhQ5pEPxPR90vxKirDiqgN2qw
 A0Fkh/cK/KVPQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Di Carlo <a.p.dicarlo@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20260330144553.2525883-4-a.p.dicarlo@gmail.com>
References: <20260329154709.539516-1-a.p.dicarlo@gmail.com>
 <20260330144553.2525883-1-a.p.dicarlo@gmail.com>
 <20260330144553.2525883-4-a.p.dicarlo@gmail.com>
Message-ID: <179812107460.3799525.14174272092281102772@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOmMX+vuBopEhZqgBGjn3O3Al8SlBWIFfQj/mRhnf8snsvn9RsZJ55a8L5yGZioV23szpcuH/xG4I469hBUS5ArqQZB/bGstPXLNk6DDvZrr+ZSAJttu
 xBiDjCLr+WkkJjT5af7SOwiQpInMGBMlj1SMUWMVfXtGoqVL9Mr5fw/MElE1jhvvANaSs6y7L7n6vUY8H7WTYqs12sUJhg6t5pbz7CVHOzWn7FGWqpqikii6
 ngSnhq/iT6YwZuEjphHniYgYu6cZTMR0FjM1w0rTrxM=
Subject: Re: [Buildroot] [PATCH v2 3/3] package/gst1-plugins-bad: presence
 of libgudev enables udev support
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

Hi Adam,

> +ifeq ($(BR2_PACKAGE_LIBGUDEV),y)
> +GST1_PLUGINS_BAD_CONF_OPTS += -Dudev=enabled
> +GST1_PLUGINS_BAD_DEPENDENCIES += libgudev

I checked the 1.28.9 Meson files. Only sys/va reads get_option('udev').
The other plugins that use gudev have their own checks. With VA off the
new block still pulls in libgudev. This one-line replacement can be
folded in.

    ifeq ($(BR2_PACKAGE_GST1_PLUGINS_BAD_PLUGIN_VA)$(BR2_PACKAGE_LIBGUDEV),yy)

With libgudev selected I checked both configurations with printvars.
Enabling VA added libgudev and -Dudev=enabled. Disabling VA removed that
dependency in my KMS configuration and gave -Dudev=disabled.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
