Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682DC606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WUyekadl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PQ5EXsxP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4086C40B5D;
	Wed, 23 Dec 2026 08:56:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gs_-xg1aYzDs; Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3721240B33
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016202;
	b=LFivCg39+3XU69wyBoyRGsxfL3X6klNqSSWpuO9LdPBIrdrhMaoM/Lh1Y22TKjVv9wAL
	 ZSBiDpZQvBGyCR/QjAMTXBcTEJfCfBatB6iwFxqKbNcjSase4IAg3IOVngA5Cd0oOltkL
	 s6pO7jESK7QYIKQjGMOaHrLNaQO870JfFQZCR6XML7x9UCqL+Jk81+gdleapmAyPloPgC
	 8qFUSGx24jLaPGar1kn2v9+FD26KtnLEeZSDHsf6DOHpwl08wNXg0+UP2szMH3Y0w85CH
	 O+5AFi8upGA8REv3UFHc7EsB6ioKnBEioEGj+DYNy2NhZfRZqYxZ6txTVhtMzW3ZalA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=h5cegBhvzjD+wukA4zc6GEPsaathFaFtCt1Bn2SnrBQ=;
	b=ma+embrVAwPl6ontD4pliWz2wwOAnlqlw86lbCpA7iI119UruGm78tF1aJTMXlZedr0J
	 3XxWyGMxUAEFbbJ5yK5MrW2ZQrcMttxUsC4QLLV45TW4xFQIL5uKE1WL4MdKyfAoEiefL
	 752BwwtXdOwRJ38GzkEs6OOjh8+OR5GqW7r3ivM07w72MCtCnP4n4g0it9uYDiqO/hQVU
	 Wljx+VAGe/yC+q+f/vKe3wB1qUUDaum6Uwm3xLQpbcxkhW+zwDVEQUhwb0axD0+Uly3Cw
	 sG11LElikRUuwzCpk7CsnK2+gKFaSfzUN+yviWBxVCQkBbJQQLUaQ3ta846WWPoQGeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016202;
	bh=h5cegBhvzjD+wukA4zc6GEPsaathFaFtCt1Bn2SnrBQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WUyekadl2Y2lTQ+XFTEPlkaU1Ll5EnOko5QMOqXjAdHyWcYVwb+S50KnL6+2c/ilX
	 L4j9YTI0FeJ+WKnfdv6//BNlATCGBoX+nuEySM7g5+gdpHbJGPxcH3UA8JErtC66UG
	 Pn60BCeJ/5u/tVPh0VSP4OKlHh/SiGmIIu7BmdAlhvCerm0Dd0TDQmfWS/sYBJuAJd
	 YMUSKd0cmRm9XG7afvYkzPrGEIMOfJ2j1JYl23YwZ1dfHj8uTAphGtFJhBnjKbSdwd
	 Fm80zDgRMqPYLWgbR2ek63NnMBoIBb7//tgz/OG4HaeHHGof1ga9ORc2Z5aQ2vOzVI
	 OKeYzaxNqQ7rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3721240B33;
	Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 71E0C2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 57DC380A54
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yOHimHKNqLuY for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 842C0809E7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PQ5EXsxP
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 842C0809E7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:40 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI9Hx4XbF6VShgI9Ixh8s7; Wed, 23 Dec 2026 09:56:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016200; bh=8Xa6ATcwaDPbEv4X6hAT1cAltMY9VUC5EYa9ckWyVrY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=PQ5EXsxPRjlEevHLvfUVUx8qeS3hVjxwt6CnWCbhBBqnpmilAplbua4eheMQOrGER
 QWKP+fWBCwy4Jcw2ngkDm5N/0h3IZqhnMoqS0HU6wifVyNc92eEvYlh7KUo5R+BT6y
 pEEtepJ8ZNCqgYt+Ako9SytvR6SmhQzIqit1Uef0EqeY9sLXsqWB8b7fc38lwL/W48
 MOk+vzFKV9yn+ns8oLrhO3cG/S4tTnKSX93g1dyvtnjcbWakrF1rfOfnNuwkwa8NXc
 Bmwqfp9SM61twhHC+CIqs5/0kViQ72dzFID9lBbqk9JUhhW5IU1OLQtjdufR+P7uG7
 JrF2pEhbhslVg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: francois.perrad@gadz.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:39 +0100
Message-ID: <179801602318.3730859.16652624675511872565@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260612082022.268330-1-francois.perrad@gadz.org>
References: <20260612082022.268330-1-francois.perrad@gadz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ+rVxWWjlQR4rjj7iOo9OdpS9XG4piMG/ECA1z4UfGRsUVvOtQMG9JYyeBIwIQ959ODrgYxwJ5QdvxkhE5KqwiAjJkOdyNOdo9qSR8s6Iz7Cz3dWwiR
 HHVAkdl5EVI67zWsszK/Hh1cKjP1HxHNNKS+RY/MKZJtduzDUyiFXKHxrwuNy4dVvcoP9HiWfLDk+XJlu6ttsJMrrvdOUZds1rS1WozznMwLmvqjx2floBcC
 pgCTSXtKoy/iWhBrNltDax3jV42ne5ZmacQT5ws0/Qc=
Subject: Re: [Buildroot] [PATCH] package/lsb-release-minimal: new package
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

Hi Francois,

> +define LSB_RELEASE_MINIMAL_INSTALL_TARGET_CMDS
> +	$(INSTALL) -m 0755 $(@D)/lsb_release \
> +		$(TARGET_DIR)/usr/bin/lsb_release

This built and installed on x86-64 musl. I then ran the installed shell
script with a minimal PATH providing cat, cut and tr but no getopt.
lsb_release -a exited with status 2 at line 33. It uses getopt with long
options. Could you document the runtime requirements and ensure the
needed applets are enabled for a custom BusyBox configuration?

> +LSB_RELEASE_MINIMAL_SOURCE = v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz

Could you also use a package-specific archive name to avoid a generic
v12.1.tar.gz on a shared source mirror?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
