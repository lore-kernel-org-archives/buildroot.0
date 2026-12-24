Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AA7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ohykGSMa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TfC+X1Wq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D816040BE1;
	Thu, 24 Dec 2026 00:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o13wmlO1OpZP; Thu, 24 Dec 2026 00:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 006D640B87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070658;
	b=IC/VNRqeGFWbNw1fXJWumP3ffXD7mGPJc0vrcAHWWiop6QaZqKxbeS8yNlzxTB92H/zM
	 VkfTCtD0Q+oW5ki010IZLTg94XtEdtF2ara80rp0KR0MDTj+IN1Jicd+t3GJFa1ns4zYo
	 Jnpnos6QUNcEC/YvYWdIY5M6bcZoyibEcp3o0L2ZdW69b5KEo5wD8hSLt/dwWI9bzFFHZ
	 4KZRnsny/KhEu98QHQTGndurIb7fQN2hwz1WDCDhZGaiMm7rwpPq6by/4aZLHIYYaSOlB
	 xPAQTT0Y8PIBQgrmIlTLKvE+EUm/0dNW7NwFOQnrNYUdOfjz6S3nNQ67Hwc4ESmZZcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070658;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=h1mKEp2fnQ5gOmXAycwoHuAWVrtN47BhaX1qVDRvhYg=;
	b=Uxq+3iQKy7jv0mW2vAi7RJYRICSMOK+bisnh/Et1hpvf/RH+Edxr4rEgQtFWWWgo3i46
	 Whi3zxcBw5F87+hSTAf30oqhV0Lf4PwT0J7QnRmWoSzn4j3jo8MbpKvsMPS9g3ZEa6rl0
	 OFQPMKRpCnNAPYtWNFKWZ1Bs+KNBmoiCkiyXkGZccLi3JeFD076UBTPb6XJpnceDyZNIJ
	 gVAxdKSxcu1rCHTkzsFHu3C7TJN5a0BMvKbAW36fAgND1p8sRnbSJdHMeezqKmNOY6ruC
	 XO1gu5YOME0OG0C4ycy/RaY1aGurRHx+MFs9YOFpwMVdLMVKXq8AnmPcaCBL1ApyA/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070658;
	bh=h1mKEp2fnQ5gOmXAycwoHuAWVrtN47BhaX1qVDRvhYg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ohykGSMaZRf7wh2kVkLV9enUE+Gs6YGpe97+fk8BWjwU/t5JD1oo6Gk5bbw8+yhPL
	 knpYgsbTLrvLEG3+qFpu3fvbo5+Dr6CF0rIIHZNDvOKsCmPuW5nC8E6V8mXjBwpmHL
	 1H48ylsrZZkuTKZjdaXfUPkpLWVvVQSQv4TOqjWaBdCc6gLIQkbwxKxCsEDpoEaEMm
	 SQvgAA+DPHGI0fdXqWrr2zV5Q6gdXkmVYD6ydIbYCy0Rx2+9V0XoTGxoIqh2R0FJwi
	 WHCr/rG6zjGGaGogSCGZpAOyT9mT97Oxf+guItUMH51agpmihRqfpaCNqtrsJdh0mD
	 WU4ZGj5ID4e1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 006D640B87;
	Thu, 24 Dec 2026 00:04:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EAE53F9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 352FD60B92
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mNO7SHI-2bCs for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:04:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 250C260BA4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TfC+X1Wq
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 250C260BA4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJXxqAvNkTaPgWJXxQv1b; Thu, 24 Dec 2026 01:04:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070651; bh=E3IZl9FSWsUnoyvpmQwysBB++q4So1lA5n1gsg7faEw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=TfC+X1Wqr/l+P8e71a6fMDsTLw4EeIM25ui5+/S+JL1q08SjORZlu70HCIsmCH/bW
 OujOJ7H0JzNpud6s+YZzK9PVbh8N4dJG01SDceTfRbwI7DX8hLZ1ROQIeY9XqTxbVf
 s0NZtrypFlpDcrCLoz8XMeEpz8adCAaYmD9Ar8ZsXs0vWEIHEf5bHZuTWIsdqUE4xn
 ZIzqfMlyhRaS1XI+3ZAAaYDkrE2/emvb9FhckSP5eazwaVYXV1y1bSJ8OFpzV1kFXc
 eQG6PqWI/DGrM3jWDQPi4pJ0NpLyTLn5/+jXUC2AXeY5vQVtDNohm4k/iFX9Cjxwut
 LxH2pCVACBS3g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251223221440.61806-1-thomas@devoogdt.com>
References: <20251223221440.61806-1-thomas@devoogdt.com>
Message-ID: <179807065139.901642.10586542972514386347@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:04:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFQDmciCsI+3KN20jCBv9yTVYfJoK1X9OqmRJJXAxarbnBnf5liy6RfRpS2Vtki/6jLc8O48TMB2QDpr1trTTh3m9gf047MiQ7/MnYWKJoURMHwhJhcd
 NeX9O4H+DK0VCom2/BlnWZyyoAp3NzrmeLfmBl/piXm7GFf8Y1b9a9cDF9W/yn/y0Hl9rOGQ3/CPgYFF3TeFCTIRHzJ3P85VaB/cEjo8b0/xq9zxD8HJa9tA
 LWqkhjz3Kagzxh0Y9rg5J45hIwZgX0JzLpDHQVvm88U=
Subject: Re: [Buildroot] [PATCH] package/gnu-efi: add host selection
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

Hi Thomas,

> +	PREFIX=/usr

I built host-gnu-efi 4.0.4 on x86-64. The libraries and startup object
were installed under HOST_DIR/lib. However, the installed gnu-efi.pc
contains prefix=/usr and pkgconf --cflags gnu-efi returned
-I/usr/include/efi with HOST_DIR/lib/pkgconfig on its search path. The
headers are in HOST_DIR/include/efi. Please use the host prefix and
adjust INSTALLROOT accordingly, then check the installed .pc file with
pkgconf.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
