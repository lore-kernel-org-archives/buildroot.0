Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2131606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DadShem9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SO6uLq9/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9B1960720;
	Sat, 26 Dec 2026 20:07:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qrwMZyFCli-3; Sat, 26 Dec 2026 20:07:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DD9C160690
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315635;
	b=VRb7aeoApMHxCoGzdOfFKakrkumeP1lDpe1cvWQJ5Se7qMGWZkcthGNsFpq1f5sB6/JO
	 CCH8niHUX7T3yhIzTrkJtTyVXr0U23OMI3t0Yiw6s2Ob9yZ3gy1QO/O9fx1gJW5LFaEoU
	 N4bwOqCRxVrk7QBx3I4GDxwz2DXy2a1GKyA84Vegxza8CJmvQBpKQgvHxsTHH57Ruqo+w
	 R4rhOi6V0BB7JOzmngN7qe3MKiLZi9iPrfPuM5skJKCMhREZ/T3h2o9WguXW60bygdPAJ
	 bb5x41YdoAcE2iSbp/g1BW+5SBIxZHNa6QjYLtFclizhd4vhrumoFD5M8lnCE0EDsSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315635;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/7fcY4uBLi4eb7cZmZhO+EuEnqPM2kwB6TDAna3f29M=;
	b=cN1pi2gdGsXguOlmMMmZk6igKu6E/1R0l6E63Boz9wTLBiYrrjT5po4f9QMXyAocRxT4
	 FDiTAl5Y8BPbxwtlggZol121Gcw0+xgndceVkBKg87XnABryIj0Xh50tCNO2gkWN4h6nr
	 8oYlYmaXsfQe2inq8AOEgIGkBhMkai3sKKHjnclJXEENI7qebUFYopHWN9LFqAVdMvLX/
	 Oo3SNUgHRf7fsudMEKf4YoAcoZrJbi2INZ0AHGSwwbyZW4Mgfm0KOBNG9QW6ckESzb/NO
	 G7YS1nkQ1t5Q2aMQQJzweCQAD1/CEIml0UXwK1buWXlzExmFhNLFghL81lVEZTJqc1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315635;
	bh=/7fcY4uBLi4eb7cZmZhO+EuEnqPM2kwB6TDAna3f29M=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DadShem9dxw/OaAdwDsVa2iohQ/vNjXSZd+AztNsfGYWawtoPf+drTBIe2Jyqxz/L
	 fw0lGbjA+buRM/tazmEVukf1rqIsU28d3wtDcjBlIY03fJVBOaQkJ7q2QK6Ih/ZXya
	 wzP6cyyrgyZ8coMHVP9e5yGpB9b1dhb27RQWxSQjMJldhHlYcUgNnyWSVvgsCppOQY
	 CGv4emv0qGY4gNU0ARX2fEdsXbp23cxWgxkl152Qg5u4N/OpFFwKLVXPrTuvSQi8a+
	 Sofyj01nwHOFbpv/kqnNk3sbUGjw+XnJmRg8q/4ibkzqkC+/fLL4pvsoa0oq6eiLE+
	 matRp9IbACI/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD9C160690;
	Sat, 26 Dec 2026 20:07:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4316343
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28D0380A96
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 69dqsFgHISd9 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3B45780892
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SO6uLq9/
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3B45780892
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:08 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2kx9vAxct6mhY2mxJEsU; Sat, 26 Dec 2026 21:07:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315628; bh=88lkGtWvAY6BRBQvEp59hK8io5G8eUCXiD1+jKvOHnQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SO6uLq9/584a5ovrd/FihZ/hHkTKUjTgs0YVuicWlaY4oEjTjdxPckY2WhNG7rI/C
 9SfjEZwAe1REkpwdicBUT248eeGUbl5g03tpPFqUC5f3YQhidjFIB0np2cPG7Lsb0F
 6Y1LIqRxcrbgRL/tE6OKYCoJMVR2xll0vf4GVOQe2UjSsvlERD6AJvPc26KTQRxlzj
 Cz9CgcFPhnCTyWoli02N5SgiX6U6kQS+73l209IzN2UobI11VaAaerryMb2AUmNDxX
 NtpTw+Ock24vfsQEjw4V8cYTySCd8xbm9rrt9qbphzJ5YUYZaN3xK49/o3tZni+6eT
 RmtrLtwg8Yy/A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261126110027.308073-1-adam.duskett@amarulasolutions.com>
References: <20261126110027.308073-1-adam.duskett@amarulasolutions.com>
Message-ID: <179831562875.1338684.11656879830356007129@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOcWQJglXRUU0O2Cq+lxQ0XzI1IgzKQ8KTgauoby4Y6QyQ8gu92mYTtB0XFBS2X6ZWnrJEz49XtscPkt82qQB+xagsW+doI6SV69KKgdx79Z3ZVf0YRL
 ZbJ+4ZLQZ/B4POZ8zFD4J/V41Vy2wdbzwI1M4obk9Vbfj+6Thcx+NkiyzCbeRu2T1OtgBm7geb2KzyQOr4floEwHh43sv7OuyFsXm2G/bjzWU9Ps9wv5xCwh
 QYYi0qOaWgr/bKLMePVw0YOg8ZpI18xlS0J8kTdIXNUSDhfr0UTqbeaihM9lS2vw
Subject: Re: [Buildroot] [PATCH 1/3] package/openrc: bump to version 0.64.1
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Adam,

> +OPENRC_VERSION = 0.64.1

TestInitSystemOpenrcRwFull passes with the series, but I see this twice
during the ARM QEMU boot.

    missing binfmt register
    ERROR: binfmt failed to start

In 0.56, sh/binfmt.sh exits successfully if
/proc/sys/fs/binfmt_misc/register is absent. In 0.64.1, init.d/binfmt
returns 1 unless it is writable. The test only checks for empty output
from rc-status -c, so it misses this failure.

Can we keep the old behaviour when binfmt_misc is unavailable and still
report failures when a handler actually needs registering?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
