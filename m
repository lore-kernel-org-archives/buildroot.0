Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD94606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B+cdX1zI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LuOYnbPm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF2E340D20;
	Thu, 24 Dec 2026 07:42:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4QMm5J30Mijq; Thu, 24 Dec 2026 07:42:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B3D1740C60
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098134;
	b=LykD/153WBbeqoUOR70UTTrwpbK3ZN/4HaUxIRLN6XpEKJxKYpNcAAQnNc4YMZm7hSqV
	 lQMK+ADrGqDrhJ/P/LV0i4mdAn7wYIkgaJN49/1GHYUpiFk5WRTQMAmVb50TjJDMlWe+O
	 9Vudk37fZmjJzKhDwXN5xIFe8D7ewbouEOFzAPZ5hDUaAeqqJIiN75pqGaduALG8mpuGw
	 aUxCkgwegoZBBa3xYEvuw4TLXFGo54Lfq+AEyT1Qrcfn5TYc4PFsrHKPkYBlwShcx7d0w
	 fzKnOMVXux6OlsqX1qNkynmIv60ib43BBvkSTXIMeRqbThE6lQxBUZjCYgHkMcCQDeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=nr9miy+HRMeuMDJ/inpfaKQtQDz0C5AiFF/7F8iw/WY=;
	b=M+yb6cCRpx2c8izCB0vNkVu7DrRc8dxz/lAVjgHyoSpLMXH9z8dGVXotRs8n1Se3hhoX
	 ah/Ujy5BTDOSPOnApC2YxoZ995dhIcQydaa6cSz5nArHpbBfL0mrYvXI0hXbT2sDUtSFi
	 2+S/MqbXUzVV221ZuzI8ivPuNunIS/Y2yS2Ad3SNO/pVRFf3bmR0oKvYxwSjv7wOvwbQ2
	 egzdYH9NXZW97rqYsxlFkyalwFITEcc60FdPrsAut3dSwUc5rbmLrffbZbw+M0Tz0AcVs
	 CA/2bG/hB8XzMFvAGsK+P5O0GL1ohaC7eauxnr67AL89U4Dfclws25Ty+o9TIgpxJ1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098134;
	bh=nr9miy+HRMeuMDJ/inpfaKQtQDz0C5AiFF/7F8iw/WY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B+cdX1zIcl5qCbzlwRBj2hOud7uYr8JJLzHlqCr8tXFSaPcXYivIF5SdeBKorN3iH
	 ZiP64fsnLfPHI0g7aliPs4CK4bPzvN5pbnNQ/trgp6h7HCF7l8aFu1vwPO4SgYird2
	 bfMXEULAp5kMpq4ECBs5GrzUdiBNOhXanVV7QPf8FkrCpg3/aUuZ7HaVgQUTspyHc4
	 SiXr+WgPQHU7YbBhviPSJvzlEz2lIZ/GTcql41e3t4WEAIDrQ9vHKeZFesTcVWAj6R
	 NZZVNNPag64TwYPaIsxH/8Gjg403eBnqcarXliEzQVhREGv6emZ5rVSZS9jO5C6D0E
	 me9qqNDOoTjMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B3D1740C60;
	Thu, 24 Dec 2026 07:42:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DD4BBD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF28A401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uJ56-bgG4sv0 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 92F334029F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LuOYnbPm
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 92F334029F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:06 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdScxJ1x3iOfWgdSdx6jTd; Thu, 24 Dec 2026 08:42:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098123; bh=KBjAJbl9wFgUcPCZNnSq6ZS8N7ERqZOOgg1JNUhKZOU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=LuOYnbPmdnQ3NIiafW2qxt35DObbelrBv+bNEnXPRi/dfEXHPxAjdQ9l0YgG2ZF6P
 l/ThAoGrMmMUhGuWeL5ek2uWV7/W1O4Jpe1NwJJepAxoGubWnyHxBYIS1KYB8ZJZJ+
 UqmcPdJ8FqVc91aQgUc9dTHD2ZbHD/Ap4MuNWkCBsKhG/+AA9Cmb+xs9RjBH5EbiN9
 fkTaUaO6y4+3zGJOVTpvyluT6GqMSFpSZvZlTJ4lAD++qoYyI2JQe2wpX4Hf63Cygy
 b7JxC355C7vohQLcbc57+gvq51gxqV0A3lyno6QAP8zWecW+146s4uGywz/4aiJCFD
 VIz/+y0toDj0Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Sergey Romanov <svromanov@salutedevices.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20231117094429.30820-2-svromanov@salutedevices.com>
References: <20230825233328.35c4a920@windsurf>
 <20231117094429.30820-1-svromanov@salutedevices.com>
 <20231117094429.30820-2-svromanov@salutedevices.com>
Message-ID: <179809812377.598798.4069918525032659491@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGkn9XMgcohIInTYHoitRK8NncygkNU1+8qLobacBWmuC4YRXAFvo4h/9zfMvO20MGcts2hfjIayMge81RHNEDJJ36B+CvAhzVclcLGy3Z7f6oz3fbx8
 qIcCgWrQ1E0NX+pm+X2UQr1Nh4GnIJBkbH6OxaZ1tk4Q12g5TKsQGMU9LQC3EzMpGfe+KxgdxLTDM4BLM2LuVod5c1KxezGL5duhilTKUq98lb7j7GLaRbDp
 5nMup80t5rtzIVRKine6Lnw2kh3hP2rCSXLjD2WUIXYW1P1DVZu2gdKCC93QslMj
Subject: Re: [Buildroot] [RFC PATCH v2 1/2] package/ck: new package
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

Hi Sergey,

> +	bool "concurrency kit"
> +	depends on BR2_PACKAGE_CK_ARCH_SUPPORTS

I could select CK with BR2_STATIC_LIBS=y on x86-64 musl. The recipe
forces ALL_LIBS=libck.so and INSTALL_LIBS=install-so. Please either
support a static archive or depend on !BR2_STATIC_LIBS and add the
corresponding comment.

> +CK_LDFLAGS = -Wl,-soname,libck.so.0  -shared -fPIC

On x86-64 glibc I built CK 0.7.1 and linked sysbench against libck.so.0.
Could you also preserve TARGET_LDFLAGS here and let the toolchain supply
the architecture flags?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
