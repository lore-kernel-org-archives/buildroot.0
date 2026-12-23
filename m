Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F52E606A338
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e2QemBWw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A/E4nqu2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6567660AFF;
	Wed, 23 Dec 2026 11:10:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KncJVyKxhsYX; Wed, 23 Dec 2026 11:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F2E560B1E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024253;
	b=MuwwRlNw2uEme2XkoTGuSYau7IKwnkPQxyP0+tL7gHoRpGmDjrE1/rfosk41mfh1s7kh
	 I5yVZ9JyQtQkPUChkpvVzhBm07JtEZA/YQ6pc2saYAKEKzSbBj0AX8AujAEqQwQ1X6DPd
	 Z7bLeoGaJlKrwL4tYHPDz/gYEyUfBkZYhvbETtb+M4NIARRrdeMqrYbmYSvMwk4vrc+3G
	 nWZMeaCI2bx3CVGRqyXme0rVwot+RTfp8O2w7YmmPjOzQdnyFFnlCVYEXsSmB12T/NeZ8
	 As1dv+kdyBGOaJ3KufrV4txEeE1E45Gk70LYq5A876IZmuVgBrPahS6/U5u0JwhgnPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=i8VYaAP9yp+YYBtzrXWMezR6FxDnhrraFSBE6VrViz8=;
	b=qtzpKXHJI3w8nkUvoUR4kIetGzcJTCqZ+6N6GQ/vEkHESxHLdJXNfHL07lvgxvJrrJYo
	 IuNGDyyqbuuxxUfp1X94WalaGDun/c69CouiIbS5kdxcSnY8+9yn0gRwpAtoL9rvdDg2J
	 3M+XkJi6U0le6cgmT392SBqMGvAfTdxCN/3wH+C6/MhHnTDtu7S0tccUNp+4sMs4Qw4UH
	 mGDicKtphjDV7QHYG2SpcFEClyQAF9cP4o1XWoF9xhIIWBxuCemBJX78y1O62lwGqrPla
	 8Yb0wtllo/7qgNCzv/uj2g+MqDPcSuIi6uxjnEe0XMBNa/crIqf0N1/shQNW9Xtsqhg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024253;
	bh=i8VYaAP9yp+YYBtzrXWMezR6FxDnhrraFSBE6VrViz8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e2QemBWwY86EkAJbxaGyxpg7GU0ap1r7GTdwvOCtGnqEIjzE3auKoBJTeoP0w7COK
	 XFe+Q5hXYhaqPMe9ApL4t4KvyzV7nQeCe6v1e/eDRH6JIZMn/aJJhfL3I+KmQsPtCa
	 hOCkkCtpd+kqcidIb69F85AEkfyE2w4KDGpg+g8nM3Pz96ucNWlqqTP5Iyrj/cfJOB
	 w6OKk3gdwOe9FWGeyeyhLLG06Q8AotvxL60XXxKmjFtjhSABLzqMoFNavZvXBPKkS7
	 vyrW+NXcsTngkzlI5R2L5kkCDNELS67FYp2IP6N9N0kY/uvg3EdKsdc3CZNEoeFcnB
	 5Jw/jF1e4QQWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F2E560B1E;
	Wed, 23 Dec 2026 11:10:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CC5D82A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B359C40B2D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tg2tgdSuiNbR for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D9AE40357
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=A/E4nqu2
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9D9AE40357
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKF4x6GVO6VShgKF5xiMSz; Wed, 23 Dec 2026 12:10:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024247; bh=Shw7AHxn/574KO4pkR7+mpe4qFWqRxGgQcfHUIeGi7U=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=A/E4nqu2a3l94iyROsaXNxu48nGcDqNBwxJJRbmsLMNYJ0wYOja/Zni0/6YzzFEzI
 HSgFpESykwYGxaUblfX1N0r4xfBNS+V1BlZBUbnAU6ZcjPrcjen5q2KNrY598k59HG
 EBrAPqSXfnzZoE+DmbPuYcS5Sv/Zjtz9zGtch/99F9ZnBdO67dpIBb9takTY5zHBjo
 znuqo39tLe4nP4yM7L/54l2tHZXSgaSiZPZXlHYjVc4LTeL3xQX7nEGqZZDEMeaLqv
 8Tc88sY8TETo+GtsnV89WAb5xooQEqxXgQ8IquW0qKrrSjZTxYYAMr9atYbDxnH6JZ
 bBWfIjwFz0+Ng==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: daniel@kipshagen.com
Cc: buildroot@buildroot.org,
	Francois Perrad <francois.perrad@gadz.org>
Date: Wed, 23 Dec 2026 12:10:46 +0100
Message-ID: <20261223111046.1770923-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260629072424.172-1-daniel@kipshagen.com>
References: <20260629072424.172-1-daniel@kipshagen.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMsGHpUoM+CeSUHfcECFBPQWEGoaRkzZKktrMEdkqM4rzVx8YIZWZlfMLrN8zNIIj3uVweXcSiCPu6M/kRgsPhFW5p/ZO9LU18Qqo1tQUfvcg3lw3ZfW
 QaU868dEiJOKUb1X527rKKfS9UHXN2vELFtCUm9xxzNJyrgwFTsYx/e00ybwtvGU8nzjDk1PU5CjcEDaX3/It5cBlRpVk8Uc8VIFXVCn+DU6yBMmce3F+t7w
 EEsVNlea4Ou05M30r/HrojZvY9g7+Qjsu2TRtREBV0s1T/6Wj2yVS16+4X6iELZS
Subject: Re: [Buildroot] [PATCH] package/lua: fix BR2_PACKAGE_LUA_32BITS for
 Lua5.4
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

Hi Daniel,

> +	$(SED)  -e 's@/\* #define LUA_32BITS \*/@#define LUA_32BITS 1@' \
> +		-e 's@#define LUA_32BITS[[:space:]]\+0@#define LUA_32BITS 1@' \
> +		$(@D)/src/luaconf.h

I reproduced the original issue with Lua 5.4.9 on armv7. With
BR2_PACKAGE_LUA_32BITS=y, master leaves LUA_32BITS at 0. With this patch
lua-patch fails earlier because $(SED) already includes -i -e. The
resulting command starts with sed -i -e -e and sed treats the second -e
as the first expression.

Please drop the first explicit -e, keep the one before the second
expression and retest through Buildroot.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
