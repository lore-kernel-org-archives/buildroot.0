Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24351606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SLc5eG/C;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T0GkQMCB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D0A340B27;
	Wed, 23 Dec 2026 08:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p4NIvY78IUbU; Wed, 23 Dec 2026 08:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2E35540B30
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016049;
	b=PJcuh11XkqIc3Hqoi4gKzOi94bk7beCP0brYw7JIEsGkYYYxLFVw9AJxcT9ziSPey1vq
	 QKjhCNhL+W6/RjMHovzkqjkVQjo0GvhwtxgQE4tMWLbKgEjLWQhVTHMLedP2KmBn0X4RG
	 PeJ0lszoFLv+e0qk5oDehpVI6mzeEoLQrztkWON7CidSWrH1Gtk5zqqW1beXI8rUVlWhz
	 N6HCLEWIGKeJxC1TvwzityeuZSM8wNuQknud4qzfusRy1dEQpZ30SrCkvBk3umIgbo5Dp
	 Fi87u/ySxr1ss/SaDdv1aMmTXGrWw0YhkUYQ2PQH/lolbUGQjdH4JRl90AXbDxLHlfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=tS/p9MgXXIMu3uWXmrSIJjlVISs4U3pbDxDNu8qH3/c=;
	b=JB6V7YWJVzR097Br4HecW/pSpiy+V0IyPCKCg6v43ClvfPInM3YLNJvZ0QUGRBX1japo
	 fUpBrM6iXH/Jhx/lEFE2NQhiPcGDewAcmVz5IFgdFcVnrzjHrgu6px+I/3Hls/Sl3Omy/
	 95gqQ7+tIVXCHTawgx6KR2e6O3zKuXtDoaDORHG/c0hbSl4z+R4kXHj2Fp3c33zQcZOIt
	 ONjQQia0Gw7fREq/+y/xLCmfEMOSNQ2G5QlGl1TFg/sZOwHbBWOUhf1IoiI8TCzYcFctZ
	 Gx0U5Gouqi+sfRM28GwlEWTHISwC28BrxtqO9y1a1z45OZ6dJuiYmUs7PQ1gQUVcPMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016049;
	bh=tS/p9MgXXIMu3uWXmrSIJjlVISs4U3pbDxDNu8qH3/c=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SLc5eG/CsDcnId2+rR5+LPjx5/l7o5fgf/mesQruPe0IzUi4ykKzQx3emXP1ms9z4
	 MiO/xgIIKbUwzgZYPm7UlcWoMmNd6p+RcXGBpqKLXrSKrJmOuIJqnggd9OivTgCkMM
	 FiKNEjx36QLePXk5KhSk5ibwLLV5iu1DaGv/C0ULwT3jfWYFqvs0NoVqYx05BcrdI5
	 UfjBaWh3LXPSDDDEqdET32gf3sgDAdIIe0MP3G97yj1dW13JRjXGZ0usmaDY1OJ1pN
	 dMryXw0rAhh8jUwsPqti0jdbzUQh/R9ZYcYklkNh9z+WtFpfDd0rp+DUjJwt7pNYOX
	 pIrfDG3LwAoDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E35540B30;
	Wed, 23 Dec 2026 08:54:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 768F4345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 57CF5608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9MBGxyagW5LV for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6FCD60A86
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=T0GkQMCB
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D6FCD60A86
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:53:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI6ex4Vjb6VShgI6fxh7Wi; Wed, 23 Dec 2026 09:53:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016037; bh=zI45Vq7FzcSoHCUlnh3nMy9GcDt1vh4qwdBsVcTOE/w=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=T0GkQMCBW/2wi9OL6dSD6mybMwsGv/AxUcib4SDXCl2OW5YQUGjyibz+aGrNhL7cl
 5klmM6nJP9Tkkx4oS9lD9snOnNbNfi1TFLeMEEeXm1yToj0URlhA28qfAB6MXjVRl+
 X301+rpPFW080bXd3Z5JxICdKOAzjCpALFU/dJLdUArBKWMu97FGVLFi1GEq/+FPOd
 czmp+f0YJofQ6KVbC0GDHQZbKQN8YqG2a/LYwCAMkGaXfg7yUNOqxDntWL6Kg934Cm
 80fx3MYwcumn5EzYR6kQ6kp1nQlpmuONzRqnIMIXe6/UKG+YN2Wk7GKiHQAAovQ8sK
 iM4BLF5cDfJZg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:53:56 +0100
Message-ID: <179801602108.3730859.9275767599458357513@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428171929.2646-1-frcomdev@gmail.com>
References: <20260428171929.2646-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfI7dsLqGSR6ueXSY6uTmeHHLiYL58t9pSRIQip9dV7nXOx+cRz9jBnUmchDGZiH20iB+vD9YAozhnD6Jub6rmmaKm338WWS0EABqYwMhy/EquG3e+K2A
 hpX++1Hlh6lzP/8ClAfkxTvCuYGB5ECQ5i7pqS/kCtcmPlrFi5J2brq048CJmcrPivjmiONsqZ+84fRG48YP21cfUFr/1PYD/kFr8UHzFaqa09Z89VEaKSFu
 WYy54HusahLQ0CMX7uHQcw==
Subject: Re: [Buildroot] [PATCH 05/13] package/python-jose: new package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexandre,

> +config BR2_PACKAGE_PYTHON_JOSE
> +	bool "python-jose"
> +	help

The 3.5.0 metadata lists ecdsa, rsa and pyasn1 as mandatory
dependencies. I enabled python-jose in an x86-64 musl configuration and
none of those three packages was selected. Please add the corresponding
runtime selects and check their Kconfig dependencies.

> +PYTHON_JOSE_VERSION = 3.5.0

The archive and LICENSE hashes match. Could you also drop the version
from the help text so it does not need updating on future bumps?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
