Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB25606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s6rBR1zy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L+sVjkGF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 440A96063A;
	Sat, 26 Dec 2026 17:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bcPVQIDpnpxS; Sat, 26 Dec 2026 17:57:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B25D160648
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307871;
	b=lscvqmLI80Jo33TSgGFHmcEQ23tt+g5fUmA94RuIyaxu7vhNpYfkNM/d7Aeu5CwH0Sgi
	 ztEGbb1yVii4hrEXHEuXj6sK8oQzMREf8y5wWjEuZ5nVOVNjG8lSRYKTCWqaXCB4uAkzh
	 KipTm70dhaAWz0eiEi9sygCHamDiTuAzuMkqMCDTw7oIRtl+yfIeqolZ65vL2ZeED03Ru
	 YvL8fLS8ZhdWXuvHIR1raqT+LobnJkkY13DwcQdZgGaFeLbXMJzFOFBRo3asw4418/rpO
	 e02CEILvjIaYBhKE9gjQzSxM+xGG348CyqC6vmPNulfD+YXu4zxP0Jx4P40KA2pY2Wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307871;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1puE6EVvOKJMqh+24BmLzw+mAqbz/25y6w2s6BGgmJ0=;
	b=sRcyE/+41XgVVpcwARExviAAN6Y/NxeVjYEF0oaGCR8e9ha8+3qqRgHugafV0avGG/RL
	 28h5m9iquxAincgJqTCY5x2viQNIUaJVjH5ALmA52Tub3ZKnFrUYN07StYkOIPkEfAFwR
	 osIn9Al6ZmB54M4L+xxgtXaiMN9FSSUhRnh9SMIKgRbg1GtuLJzOe3d4t/SjKhwBuJo2m
	 0J0Rs1XA8pZrv2jK+HjBUa2iuc36zvMCGJR5z9soMpl2UHZwPstFBHKeWSJ87egwHEK+/
	 74fVYG+oaogQGQ1uGteIuU5jSNSOZqISZTlFizTkc5tT/tQLt74QxgRuyxdQAxl7uPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307871;
	bh=1puE6EVvOKJMqh+24BmLzw+mAqbz/25y6w2s6BGgmJ0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s6rBR1zy0M8KIk1i4QBrcFvV67C/emkWNJZ0EeH7aq/Q4rKcC0antewoglOc3+FRs
	 jE3AIDWqKSSslvbRawJQIJhp5DzRnaKBv5WJ6sxPpfGsaAp6V6hFj9zzUi7241JePt
	 AkCptFhCJGIAwfcyyUU5LC4zBQGLWl3jg+nrEL9yFagCs5UvLZ9BTCMjcn0n1PoO7U
	 eOj6pdgXj2Peoiy/rHrytJ5qhCN3232hoQuSpzDebkvZbFYqR7M/GS+4I0E3NgbQYh
	 leuQwBeEzy+kxugcMwHLlB4tcM7rBUl0rHcCnzbfcOn0HZKg9fq1biBGysyP7gbFCA
	 0f9RiobgQhEPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B25D160648;
	Sat, 26 Dec 2026 17:57:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A96149D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 782C780ABB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id azjW2sVTwzfY for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:57:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EAF72809DD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=L+sVjkGF
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EAF72809DD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hW1Rx92avct6mhW1UxIw4a; Sat, 26 Dec 2026 18:57:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798307861; bh=YlkHGGco0DFJv9RgfnCxdcd9HJjxS1SH063a4KQHB7Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=L+sVjkGFyMku83IjUoaEdGa2+4O302d1OTDuzF9fT0KPqO06qo15KWoLBpsXUyjzV
 bWhIy9SbUeOSjhvWi43YGocHgygJz4k5xADQT+RDeAbRr/B/UPMlw/WDYbgAQRVFO3
 YLcxwKJ92yV7hJnSpw+9RIX+3/germoBZ3wvxll3Qws7TzLSUgQxAmjd30JXkiIiW/
 XIpmxH8NxlDtIvbQFiRzqn+hiGrP8+dFZ8PyBNPuHlZMEIgbImAni/fERBUFsRrqIY
 8ej7FMjgpnM+TWF5DgDUAAPkgNokvuzysi+7uXKUjyVYLdaRbKr5lSgBLy8XeeVQ9u
 clDiYvpDHDVag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, geomatsi@gmail.com, lkundrak@v3.sk, ju.o@free.fr, 
 kanakshilledar@gmail.com, jan.kraval@gmail.com, kanak.shilledar@axis.com, 
 dlemoal@kernel.org, michel.stempin@wanadoo.fr, jagan@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com, festevam@gmail.com, outtierbert@gmail.com
In-Reply-To: <20261226163840.397707-16-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
 <20261226163840.397707-16-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 18:57:40 +0100
Message-ID: <179830786080.3509704.5809515337864043660@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLGxtw4QNQk+jL/l7aA4WfwmuxfDl6YhteXnQ6Z+7qS9dQreIYKct4lIuXA1z+BCkjba6c3RRqFEoi0c+cmnKazRyMUB1Fri9zEnc4ZjL868wm530BBI
 czVqIbct3O1kg4xQl0NEh71kxQf0llwi39FLZShW7UptaMusDUc1btEinR6AaOEN/eq7sjxcp37FqrHwmW5jvYieDguNspX67iFk0lyv61STcnMbpMhjIQcJ
 gtMrnDfSHwarx1ocBUCZj0KcBPouDVjVUiOgFk8Gg34+tVWpKZepl1sYWjzcUB02ETJYrjlwALKZTYUM3BYEdQOm5uzqp7ozhQbIV0BrbrkpdHqGG/0Huibe
 xGBBLSO3A5tEhVFP9lylL5aE7wSbV1VHWZfTzMUDDk7kuFqWd7SXqBqrJjm1ZQLzP6hYZR9YGg0pALvSsZfxipjf8qwwGPyKJIMEKxIJwGeEMm8Z5w+o5Wms
 Oo1U+MKHt07NdmF7PdjkRRRUUYaVSrTNNQWeXge87D9XeGug5oME3piWT9JvuNoLRB1C2SL6Z1T5xKdRVd+qk4RiOJ4Kr0IOD3xj+bp68MMr0V70/r59skmD
 m81aJSg7EF4oePLsrJovdwIDDbTQoe59Xq6Yczmen0/yTitZGrkeIbWPFkWAsGD9TNLicJ4mIMpf1eI+wFIXgovw
Subject: Re: [Buildroot] [PATCH 15/19] configs/sipeed_licheepi_4a: fix
 OpenSBI with gcc 15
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> ++CFLAGS		+=	-std=gnu11

I reproduced the bool typedef error in sbi_types.h with the vendor
OpenSBI tree and Bootlin's RISC-V GCC 15.3.0. With this patch I got
fw_dynamic.bin and fw_jump.bin. I haven't booted the board.

The defconfig selected GCC 15 in the following commit, so I'd add

Fixes: 2a1b2030c73a ("configs/sipeed_licheepi_4a_defconfig: glibc needs gcc >= 15")

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
