Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DDC606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XH+qymdD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Rcux4XIZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 334D560AB6;
	Tue, 22 Dec 2026 18:38:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iWBU9CbL5SSa; Tue, 22 Dec 2026 18:38:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55D0960AB8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964692;
	b=FVxR4IWgCHqsWipz6mBnucW1MStlvKr5RgMEcxqiuL0jfwWX9pBy/DIinBSK7zTh3E0B
	 GswldA3IkEinWLRM1GjHN3mzu8cbma/F3BwXDRQ/X8mD+K9yam8t+l3Bq6Zez5rHD2eLW
	 w/Y8DTR7/pTJ61+VX3yY4z18jz1UNn8yyVwSLteXZlH86rOQ9uMVnvbogsn8KM3OCPkyM
	 g5VgRBcX7V6lZLdiwKKJbiBwHKIl5hj+Ob0SGTa6OkEj+vsK0avN4Wmd6qmA8XSdiCmTj
	 xLH/mxn0pfZZaB/WdZHJlDICmmSYWUBTBLHoQtJnuPUVNbI5Ep/wbBrVGAcM4H8tKJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964692;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NSXJ0goLuKiPZ/oxhOmQlwEca8AhowyiYd/fpFGwWFo=;
	b=ZmUV0hxisHFhPCWAth8vEf4Qfn7ZKdyq1tVKnFJHL3rLBpG+ZQdSbhbsBGnoHqpEu3+3
	 0fBusq3nv2v0ezGne98zTGa+J+obaYJjGVvjlGqUwUd7H28R5ErESYM2TZy/oC4QaI6iO
	 jsCLAVvk7UbGXljvnnyrAv+HJci58BUMrgrcUQuKSawHU9TQujX0GjMCIoshijFoLsub9
	 B2bKYRnUp47At8cOzLQafefJpbGDLj0cM3V27H6DMcG86BmQo7kG/LkWeHXMMEDitImm0
	 FK84a1WeZQ4cCvBZQkkHzjbeX6tiJAMOgIfoaBdTv3OqatMxwfRmyYDv6QqKR9WbLOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964692;
	bh=NSXJ0goLuKiPZ/oxhOmQlwEca8AhowyiYd/fpFGwWFo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XH+qymdDUV8cHqRPkLFfDFSNrC53yj1sZzto1NMEEdeW7nBypeOlB2INstZNM8LVO
	 MQorPB4DRuihA0KRF7PUYKAq1Q4SaZmTiLBON27SpESviBGp86dTqHCnjMt2BBGmRT
	 z+ZurCUFhIqhlmtzEO/IyvnLbPEWfMaoAFpVURtP0UpzONzQD0v9gDy/QDq3cGEc2v
	 fiUvWG3ttv3SyVxfU6xnxKtXT5Fn5rrQC6CZXpnIa5gZMT14ItIe96Qkmtf6WzqbOv
	 X1A1ijZLlxK0GwO1mDKnqAdhiwK7ME7AIVPLgdfu4CCc8jmajcaQaG83FOg38GJ/kD
	 2QNXsBobVe4bA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 55D0960AB8;
	Tue, 22 Dec 2026 18:38:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0256835E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E8645806A4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IqtmZyim4vvo for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 08EBB806F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Rcux4XIZ
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 08EBB806F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kNxAVFu83fQg4kNxTWpZ; Tue, 22 Dec 2026 19:38:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964684; bh=r20TNVkKxAk7IUFsej9VwARnxh5iraKfZusKjCKLZEU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Rcux4XIZqwpaXrRQ8C31VY1gnxmZE119WGPxvV5/RldXIXfahlJESTgtW2FvmNDUV
 UzvqzgCucQA7MTl9MlySOGcMKB7d26UPIaYyNav3Z4vE3+HUM/L/KLIAYgFc54Rl2v
 Zx4pK2qsIL8XxDTlEr7oV24P2Jkr2R5zVl6hB0UsXPuyNbl50t6pZSC4OmTooRpfhM
 EXEWcCYpEQXR6vQcRN9hz5uEHZDhoQtXoDsdJewxZhDx2z8e79bnDZTez46QlTQ2tn
 n8cAD0iyqyaNT307b6DoP6H5VvcvSD2thryq1B9nZMzYt+i/PJ4vCJqgx4lNWG21KK
 jY5Cr8CMHz9Dw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: vjardin@free.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:03 +0100
Message-ID: <179796467183.2252777.9550582840400411741@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260208173627.881651-2-vjardin@free.fr>
References: <20260208173627.881651-1-vjardin@free.fr>
 <20260208173627.881651-2-vjardin@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPdYfcxHyAqRf+ZAuUqTYlIZ28MwvNJaynUIZJJK5vnryv9cL1CrJnHjLospxZmx3yQoZNwYSEO0CFHzfv2Pbi6zWUTQIbKvLOrF1N5oLnPnN1eV4kR0
 /28ShysqaiH9Ro9xZwWFqhiIbycRUmY+uUuo9pt/ZoTYTcXgyPb8b2aQDfheX3YBapeat0WsUNgvYHWQmY/1ikE/BBD5wP0YYAAYfXoVAw9dahQ/xIEasRvJ
 1v2xe8lDB/VJ09ducsSgjw==
Subject: Re: [Buildroot] [PATCH v2 1/2] package/rpmsg-utils: new package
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

> +RPMSG_UTILS_DL_SUBDIR = openamp-system-reference

I built both patches on ARMv7 glibc after merging the DEVELOPERS changes
locally. I found two identical 94,291-byte archives under
openamp-system-reference, one for each package. Could you set
RPMSG_UTILS_SOURCE and RPMSG_ECHO_TEST_SOURCE to the same filename and
update the two .hash files? The shared download directory alone still
leaves two downloads.

> +define RPMSG_UTILS_INSTALL_TARGET_CMDS
> +	$(INSTALL) -D -m 0755 \
> +		$(@D)/$(RPMSG_UTILS_SUBDIR)/rpmsg_export_dev \
> +		$(TARGET_DIR)/usr/bin/rpmsg_export_dev

I verified that rpmsg_export_dev, rpmsg_export_ept, rpmsg_destroy_ept
and rpmsg_ping were installed in /usr/bin. I did not exercise them on
RPMsg hardware.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
