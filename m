Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6230A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U4qhdq1c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Pvunk1LQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FE8C60BC1;
	Thu, 24 Dec 2026 07:42:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zqYDlIhxFn32; Thu, 24 Dec 2026 07:42:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6F20760B8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098147;
	b=UNJWHP7gVS8RmyYqjNs+sHdlEqnorXi43w16jLnmx6mdpXnMBn7VLQYERGxNHjMZd1ea
	 Qjsi/XFd3cNjHbw5zQUbKUUfe8AHgeaJqzboHIYUASI5aGAzi2Xmtnb0ACCJBO+7jtwvT
	 Ii1Uix4nhq1QEKcW8hZ9iWgsiPTzUfWC0KlXqRFI/u5xejT3AVqfp8lbHwNKujUdZZ+69
	 qvYkTFmzxYp/Lb7Bs3TlLQ/Gl0WROY1Xbxi/I4IpRrJ/bPgnrVQ6F9AudsmD6ObKx5267
	 7aCCOBuFtwo9nSNg6eHKtuRvljbCLfzryL6BqkpB3btOoqX68sqPVTy/S+E24xoPpGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6C0CLmQuR3R6DfySPDVM4ZKfGIKppYcSjeqtIb4pPmk=;
	b=qkQNmvsiZuwaR4PbOeuZ97JzsJqO+tuIn7Lg2mLWfhgNZxTvEic92EqjWf4wgMwDbi+Y
	 Xjkg7RaTOJd9lCNv4UgQPWvuEWMOe1svPo5iBVeZkwUze/PXcmNICfPri7rYGc+lD9G9E
	 08ZmDLMGbRanQC4X/a4EiBSA7XSYskPGO2Hn3WmOTzhZQ5/vAKz272P/estjldHv3D+Zd
	 0FUaVDEx1xbyN0uduAJvb3CBFD+tsHMhlQaD8B1b9Qk3kmd6tGkheUJQweE8QJosrA3l+
	 XdJEW4RyByBcnSyp9U9ud19JvkU7V3xVMqev0YAmGMWFqOfMMJf/0fJyONldkG75GMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098147;
	bh=6C0CLmQuR3R6DfySPDVM4ZKfGIKppYcSjeqtIb4pPmk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U4qhdq1caLhSQKDfkjNj2/Mq2YyHlkvsMiCjMbIYyVhlqn1lDTjem7OV9UWlw5xqj
	 O0VG+MYGpBrEvS66nTFUzw8wCOc7yn2B8jq+mw1pN4mOHqKXP8rACfGgjO7vJhB1tP
	 aPQda45XZKS19UxcPhXbwRoqFy7D5TsOzEjvyBeIgd6k6wwpw3wEdWnCR9FlANf2Ns
	 /EKqj1tIxDSAdFqBwlzNvNO4hdS4uuJ71RPnOT5rGg1FQi9C4zuO/Q2VWB/p6LE6xz
	 987B6n+SeO7LS7h+XgWvltu422ehYMUW1Rhw+8gZ8m5+xNs1WKdl0ecNEJEiuBOaH8
	 OIEs4tmn0YYJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F20760B8D;
	Thu, 24 Dec 2026 07:42:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AEA3B2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A0C0B809CA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YXz8phIkKPCw for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B465F8096A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Pvunk1LQ
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B465F8096A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:24 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSyxJ2D1iOfWgdSyx6jba; Thu, 24 Dec 2026 08:42:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098144; bh=dKH7/ReXZdKfBL20Vx1QCOVGsRWxHiujAbjdkJh2Clo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Pvunk1LQXdxnV7FXu8o3Iqg2L3xLLtF4eFQAx2qyRlZDPksaQ0SabgGdABf3dLXEB
 JTq6JORoDz8V7vvWLVKvSj7maXQ76u/tU1y6BmRImeqKyJI2eDrKopL2kg5vY1EJq/
 bCGeyexGQQklp0FA0xPVOrNgvl/UoYsl6PtTeF7yEmxLeWJpwQe3Papmq9sBn2ZEf+
 MoRO09KCz5f0IaXVT42TBhJFDxY8eREw9GdyWxO1LkDUjKeottkxw6Mb0ltIPM53zG
 5ixh9EVfNVe49y0h/lfeLJ2JaX8Ru3be/yxC2ZKzNWbXOyHR6OuztcTPGRqL9Zr2lp
 08+jz0coTplUA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Colin Foster <colin.foster@in-advantage.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240103002810.1055951-2-colin.foster@in-advantage.com>
References: <20240103002810.1055951-1-colin.foster@in-advantage.com>
 <20240103002810.1055951-2-colin.foster@in-advantage.com>
Message-ID: <179809814438.598798.9143992110486494574@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGx7KWoSt7EynqiNRwzyvtgivsA4cs10e87Y91JvPxkIs1h7wtt8NEhBdCD6ZifCYdjcksIt4lpBwwlsjmGSD6Oc8R7+G2jGED2cmj4nzEo7nWYaztAJ
 6GRCJ/cACM80i8exNGalgO3iD4ptemNOHT2mESLbw+UyUXpBzJbJ8dxSGcN64PK7+HjG4aLq4PsFviYXy0ZoP8PXHolA8Gu1eQI7ea/hXA6IvrsQcU2uPm0R
 kRixYldYZ5jrInsEObZkl+ZI7v4vCDyf4jco8G7LUa54RWA1Ah1z4n1whnnAlSup
Subject: Re: [Buildroot] [RFC v2 1/3] support/testing/run-tests: add try
 block for indentation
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

Hi Colin,

> +    finally:
> +        # Placeholder for try, to be undone shortly
> +        pass

I rebased the indentation change around the current BRTestSettings
setup. Test collection returned the same 854 test names as master. Could
you move the existing runner body into a helper taking test_dir, then
call it from a TemporaryDirectory context in 2/3? That keeps the cleanup
local and avoids this large indentation-only patch.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
