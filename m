Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42107606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eEqS9VK9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MAoWAEFc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F87E405B4;
	Sat, 26 Dec 2026 15:44:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zTjVs0lBvQtr; Sat, 26 Dec 2026 15:44:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 47FD34059B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299869;
	b=Ihd2YQVrfaZKTqxqYC7VJu++kngBSwxO1OcaiNlCMZolJce9uleNrIZ5+P+sqYuWNvFE
	 p/rzmCrf65DxNL1q+1vqYzDIBgWTC/DJOpxppoBzrtt1HpZ+Xaf/z7cgvna2RwBYVoYbz
	 N+rGB05tfY6sX63nBQrCHoa62Ebs+bRCX6R2rqHvLJjYvQXmT7Y7jmOrDKlpJnxnszH48
	 lXZtEL05om9rDRcT9XDLZAKSHkhd28LKzH35SRR+G6/iw76/5z0EYRxRQRTSHX8drijBj
	 iRd0TRxhNzVxxDl3EdW3Gn2hn1daK9RCEGXRRl6tSraoys4d70dKHpOhKHjuhthnrgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299869;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yR48I5U2oMUZPGQejl6iOpybclKy7qIVwgsO0ykgvZU=;
	b=BSi6vtOC2O4I5/TiViZRW5j0gpDsKo/wWd9c9wPNsxpv1r6hM7/1W5+dE13UD4TVzWYh
	 4HcPEFpB3XhXeZz0lcpP/qQw0b1EI7jqd8BskHUbO5/3Yc5EDIR/mrQiYo0PzV3C1hAN/
	 WfLg0h+OKABeWv03r9u1uzY9wF2NTViv19nakTgpGpUUjyjc1V2u/1vpZ3C/VzZUXvWL1
	 F9tCUAPNNZpcHhfo+LFf1t73W9c3iSxPn6ISvV51FB/XHCqI4xNrhktRuny1HNHKmEg8E
	 Zei5VX2KBwP/6NHg7bnR72zcmGJuJBcrZXXsKOCc8EDy2zaLpQCJRbF1jc8PBJD1WJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299869;
	bh=yR48I5U2oMUZPGQejl6iOpybclKy7qIVwgsO0ykgvZU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eEqS9VK96ElrSwwRsew/AwKWbMkzshxgi9HlVMvXruXqT+SPbxZx6AhCj2lo+an4r
	 fLibMXmaeUUQKsiUYFCXG9aYHbBt8UEODIOpaP2Fq8DnUPMNfo4oeQl8+fRmXk4yDi
	 +8+juJMQQklh5URlFJuJv7M41VisP3usXSB5KvketyZDsXDPtkZhvB9BTo6W9VrfkG
	 ypbEb3eEgr5QaSlm+G19XODBk9ySKRXqnTr33mra+rNmnXpoHGkS7ERO6TUYxAcqfH
	 nCiMZ5aUIAeJkjcr7vm5A1VtPMy+gDAwoSG38m84NLZbqUusBnC7GAAsznpPd/f+ZQ
	 H1ZDqN4jw9bOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47FD34059B;
	Sat, 26 Dec 2026 15:44:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D436722B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C584C605FD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YZFKz6yx26NA for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EE05F605FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=MAoWAEFc
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EE05F605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwRx8CT6ct6mhTwTxIZhn; Sat, 26 Dec 2026 16:44:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299861; bh=gAk2yD0KuKVGdxEwsGZni/AxY1quRAbsVoJiBxhOg8Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=MAoWAEFcilFZK/7ptts1ME+yQBSGo+HrOpydS66E5v34e+kYq5NGe9REtWs23s24V
 4NZXu2OsafAU+Vebir5nAMUfwuHlRyEU1btO4l8S4Pncrsux2LDLAtqO8+LJbaZ+fw
 YGohrIgHcir8kYv6xtWGyiVWCblP9wa/mBGupSoDm3r9otOZk72AZpautKPsrGF9Gp
 UQN/uypSJGRHmzUk0yO7GWi6kfYBEETgAUsuArUQ85N/NwfbwtBomuRv8B+di72wQ8
 ndMeAern4xDLezlCiu4AFqhFhJoBtm8xx6ZCW6M8bqmKy0/sWPHPzS68yl0avwK/Eh
 4BqG6xQPnpiEg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, tim.soubry@mind.be, fontaine.fabrice@gmail.com
In-Reply-To: <20261112072420.2525558-1-yegorslists@googlemail.com>
References: <20261112072420.2525558-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:44:21 +0100
Message-ID: <179829986161.3125045.5341147383331131620@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGt/ZOufmFlpSutlZTL8wZ72lHjcUw8aWLUl87iQFSTkJg5Tx+1G3mFj/E/MRX2LoiQbz+4IVa5Zw0bjfuwu9OYfBWC+lcNDVebGq/5Vkk4/MJz+1nGp
 ua17dOZjmlb/c+6bHTqfrHafSD/PdmGngdLSgzYWleUBp0+aAwPk4+zUg1reBWkdPbUHC++Bruw34Z4d/yHktbisX7xE1eDd6GQpv2nvKtIYzntWJBVBc/c4
 d4FEbLUecYDgJ1/C5ud3mpAbWyYa3E5//210LbzhMyovUgv8ETwQQhctevKuFeC4haI8wiMv4QOjG4lke66Sw+K7bIM5ANHCMeth7Vo8mEdV7ImrIMEL57Dg
 nyxmxjZ6
Subject: Re: [Buildroot] [PATCH] package/gdk-pixbuf: fix static build with
 libpng or jpeg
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> ++  dependencies: [ gdk_pixbuf_deps, included_loaders_deps ],

With static musl and both built-in loaders I got undefined references to
png_get_error_ptr and jpeg_std_error. With the patch the build passed
and the target gdk-pixbuf-csource decoded a PNG and a JPEG.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
