Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69B9606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aVFGbtL5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Fw0gMiJb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C089F40C45;
	Wed, 23 Dec 2026 22:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0JHAUpm4oo7v; Wed, 23 Dec 2026 22:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EF2A240C11
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066710;
	b=LcLTh9zk/avLR+fj3evH55ETrMWboCueB59MbpVR617msXXWM9CHxEhp34hcf8vPUrft
	 iriHDnkNWQ/NxntuEqeu2mMp1QmOU8QZn4zERpOuH/oiGvl8CEy5mGnMP4nH2VZ5+s7hX
	 q9uP47oEhYONAVNQWaN6oHRaqhnOG3EfYRMvZB5rDU97KhJbuVQ5cm/XeYpQn0wql+HPp
	 ZVdMJCbZ15w+pT98444AJ1Y++Kwe57Q64AduxgTK3/gFaKwGnB+Ohufp/hhpWsvktgDYs
	 ZHB+SdrqaVR4l46DYJ/cVn9fdUwFsje9tNTbm+pjHpNQTJPHd/iYR6kIqpXLXFV10mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2vde69vEO8S98dlyixLjNiBNbCElvpK6gW2nTD5X2tg=;
	b=jDijy/HCJNuCN6zkcTkfOkxBQiNMnV9Fg7Iyfw0rHi3AAlsh9ruo1yRkMVMPxBCsWDvn
	 cYezoFv1EeQs1xD2OkUyLMGXhDJXntKjn081eQAgew3C3AcTN7mkiOtuBGsZN/U9K7yXR
	 cwKBfEw6I/zh2lulPc9F/cO5lyjnWbe1Oo5PkMqKhFY4cPzDbqY3iTzX7i7CYP/f60MN7
	 bgJ5JdHAm8XiOVAQEFBTCFveyKC45ebcS9nPcsygDvafxzmTmf43Yb04NTeFOt0S1/DZ+
	 jOydwDiqhcNk8TYaB8vinDDVjli+8RRdiYxZvKUHn7+UgMAROjtZa6Z8yQ+Gsxej1Ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066710;
	bh=2vde69vEO8S98dlyixLjNiBNbCElvpK6gW2nTD5X2tg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aVFGbtL5NaYiOfkoT6jgIt88jXZ+k1VZCudIbSxaNpLXfngHF3l3F4znpjLuk2vAh
	 BKFg/u3R1RHPEAUIDPDDWLWrrlYx6y9q8TMkkplsW+BBLWWjAVQhe3QNawEhLbxKCG
	 qpJ2OOszrvFnXUjX3IpLC8GtdLXoug5u3UVh8Ks7XZZHTWfRSTvnNzmdxX3GYxxSgn
	 2IDPYs/dZZjhtGqNYjI5ihRioo53eWW464JAEjrq6enz/VSx7QEtvUdIlj4Qe5bwz+
	 rNpE8oP0LeAzBWcP1GIjyk41acbjpieDMdtY7CkOm8JGEGSQVz4L3Sj5+xyFxVT4di
	 RYxf21rIuJuNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF2A240C11;
	Wed, 23 Dec 2026 22:58:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08C2F6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EF52281095
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pwb9bd8JQ90w for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E862480B88
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Fw0gMiJb
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E862480B88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHpxShn6FSE1gVHrxPwem; Wed, 23 Dec 2026 23:58:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066703; bh=f6ltAKKhUb2RFxWtQr2emmUHFlLbXdYwalgF7tNtPxE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Fw0gMiJbhUbeGPTpbJUD6h1RDKQA0TIoSvY/OjZH9jzg1NYaswddZ3Sajlz+li7js
 D4BWCW1QUjoCcHFUyYqzWzhF0pjcPBG0wTPxkKdBznkwKzg9z0BMm+8XBuFxljHjoa
 10zi2/P9UaOmLIYpxn8K2VlizVHP6sKKkzM3Ny01hEIJQOuVYBqmlUqFafKeUJPOKo
 yFxtGhZjabbrVeXR0YixtAyOAK47XFAXj4ke7uJ5qHDWqG7Y3Mq2xYVIzE4ZLH9XF/
 WaPk4O/CUtluC69NwttYlUfsfOAK3Js1hmWRGR+V6/uQdjm+SKeRo4RQCZkMiPvfBy
 G87yeR6XgiIIw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent =?utf-8?q?Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250411172944.1379043-3-vincent.stehle@arm.com>
References: <20250411172944.1379043-1-vincent.stehle@arm.com>
 <20250411172944.1379043-3-vincent.stehle@arm.com>
Message-ID: <179806670355.962175.13027509514623763432@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG+w2SvdiOAlCJwHSzzbQFJxqlc7JBxhmM7ZryvXU02QbqO5t4sQAcbHQMMbg0Lwm0qDboH6phXZtPcLRWpuiIgxjZ+oOPqHd1RqsrVk06QutFwylr2X
 auHyjdLmi7voVLvOEYY//GSavnTiUWiIyJDJ8V0Cy+aESQYgMb0g7SMyQcLsDbj5AeYzW6NKWUu+HNEeJ5jh2XtoimDrb9OPJKZ5X9hEumFAAwV2S+ezDLWH
 UGNI8cTQDEvAw3FVwSFdw1qsQZ45zFxrzoUymm4fXEI=
Subject: Re: [Buildroot] [PATCH 2/3] package/edk2-platforms: add custom
 version option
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

Hi Vincent,

> +	bool "f10cc760cf3f7eb693822de1347e71173944e44a"

I tested the current default f8dbb5c603302dc661f572b560bdb34f7db6edb5
and a custom tag with printvars after rebasing. The empty value check
also worked during a dry run of all. Angelo's v2 uses that same new
default (https://patchwork.buildroot.org/patch/3853/). I suggest marking
this older submission Superseded.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
