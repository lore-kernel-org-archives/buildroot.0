Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F61606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FJx5kUdT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YDjiMZLE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 747A940BAB;
	Wed, 23 Dec 2026 22:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0J4f-2N4BwYB; Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9439A40BEC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066661;
	b=QWA7H00/DJbbDcR2d3RCpg2UQUDvA6pvAEyz43N2ZepvFfW8YzPGHHD7H3bK20yibuRv
	 gyWe02qKIoO7qylq2xDGSpnSZFLfPU7Y8qUOJ/bYdfrh2Lh+oZg0tvi5l0MR+ofby8Y4R
	 xqz3I0zxPC44g8HIM5EzgsfZp4KmVYlcaWrnCC+EIW+UTBF9YDZa1UWzHYpnXinQNlb8B
	 tZfg8Ff2pEG8SPVCYaKrB6eQTyQwf6PEoh0C8AUiuwK+34Uzq/sJyQVPaLmEgUWhi/j/g
	 ScUGXjNUz0xi6mTdlzCtPucvRov6q8f+7vu2QyyulutY9+csAPQJra8OiYuV4RMJIxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qeIKadcujoXI0gcDFl3F1GhwPisQEMjlSyv8U2y4QBs=;
	b=owrMmuau6gzRIMIjUXEEgmDkPw/2IS43KT8IDJi9DTijjsSA2HfHiPDWDKVC/D9+HjJ/
	 Ytd28Oyo6nTUKYzc8JyAmTk2dSlo9vZhfo8nK4oxCyuCT2eOq9qiKiKMAtcb4ju8B1B2K
	 GLdQxmfie3zjLmsq7sCodgph0Bss00YYWDk5017wdx2cUX4yfPmUcsaaTzIK0sYCYWV/M
	 7FKnplEXWCQqmGhmSjKXFPxPj18Q2HKnTW2AVb03DQHt3urJ4SxPRLKOcvJy4Bb8bGtBs
	 K0iTYLvGRKPatQO8URNkdSH0SlYfQWLoGzH2FmbAyjxa4WVFDq15Zu/PiCHTSqsbuxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066661;
	bh=qeIKadcujoXI0gcDFl3F1GhwPisQEMjlSyv8U2y4QBs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FJx5kUdTv+JLa0PRXqBctm2kiXreFqA0v3BiOZsoaxuaCffvUqnIu64dUSQMdF2rq
	 4hTMqK/3KIOsDzq6GYAmtAUG+OGmqGKEm/+IvwvXKhuzem1rjx7mil8RIhuB25Wl14
	 MD1wI1V4G8f7DeSBaI6qHKjnkW80lOke7VwatXZk5U/CUVnnUGzgSPppUhl3FvKjb6
	 3+BN2oWYkdA1lUSC8YqSys+ql5oy0ErVOoIZiALak2ZqlzZD7a+LvPGd4xu7zXnt9K
	 8G160lIyc1JHoMKVCj0bkpCL5QfIeBtMXtAqAJ4oFd0OfVHTm2euMUxAIRQ5uoqKGq
	 QOTHWsEUN9OTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9439A40BEC;
	Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E6156C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 13AF140124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5nkMLljrGMkh for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3F2864008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YDjiMZLE
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3F2864008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:39 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVH8xShaXFSE1gVH8xPwX6; Wed, 23 Dec 2026 23:57:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066658; bh=WSF+U07oahMwPF9TRuymb/2GMUy6nclvrtfZvWrOX2Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YDjiMZLEhvc783Vq2jev0Vxt+XG7t471HTCOMhvPZJF40mySfYvMJ+9/swzBoUVAs
 AmTIVbkP95OQJdgqHUNSpXinCzKpvHIRqTI16JZSlwjcM0hXTZYoHqR6Mx9dqhNPum
 VVKYm7TDbCRSB9WxK9MY4GVj2pzg4QnU+EAZj10bDVqGZ5J7CEHNGzoqSJEdQOjm9m
 0mvZ1bOgvSBEBjTH1mddpLo85WdVRzlT4NrhZuZQO0xy+U2DC5ttatqc3YtC5CI4BN
 4NXXxayEAgsWkRpSxxtvM+YErm0gp8nAJrjana4I5CXae9wSrXNa/HeaMjFk0FnLg1
 ttRxzNS5H4+qw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <3773df5c77e0f6c75bc2fd51320e1e801bf13d46.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <3773df5c77e0f6c75bc2fd51320e1e801bf13d46.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806665889.962175.9991271885878776617@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK7Xp2k4yH71yUh6uaZ/rvn6dVriiSNxxsy8VF1/OM5P7uTZXdQXaVwVYa3Go1Qh++vTjXWBF4mXszsichzUAjrWQ6OtCx2ffmvnxGqLIQx9zkoq4sa9
 ixanyUv7i2JOy2X0p2ZVMrBzfNoJFQImZooHbKz8F/mwqTi/qul459HhvZd59hJz7rlTCNMBlU37nLtRYNgHpF6obGFMyN48YJ2AVlTC6KN+cRluLtk3SlaM
 B27u3ZLclXDRxlrDx8Z5F77NrtPPtJlQ9BTwT9wdKlg=
Subject: Re: [Buildroot] [PATCH 18/29 v2] package/boost: add graph option
 for host variant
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

Hi Yann,

> +config BR2_PACKAGE_HOST_BOOST_GRAPH
> +	bool
> +	select BR2_PACKAGE_HOST_BOOST_REGEX

With host-sdcc enabled I got --with-libraries=graph,regex. Both
libboost_graph.so and libboost_regex.so were installed in host/lib with
Boost 1.83.0.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
