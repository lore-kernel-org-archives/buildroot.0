Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6B3606A697
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 10:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WRio3B5I;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=VbMMYFTM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5BD760697;
	Sat,  5 Dec 2026 10:08:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOqLhUYAEruL; Sat,  5 Dec 2026 10:08:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB6146064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465314;
	b=Iru6h0xBcZmGhCHMZvjnDnjJLeizi/W58V1UW/WzKmGjyNgELcsi2BZWW8IwTeP8bthH
	 cENuW9813gYJlHTnL+jSzyFz3IYV3H2bMHzntlz71JrJE9vKq9M4odNt+o68Epa8dOIWJ
	 WBmkf9dELfDoXx196ZDc3cmLG+Zfzji8NQeBONmVuHTPaFhd5I5K7VFkaywUS0g7kHc8h
	 78N2/6L67AL0NPR5VL3zjqn9qsqVxQz6oXY6wY2GfpOhtNRkfZDUmROAaQU/r+biXXAUI
	 wams9uLud/uskODKyZdseMcRXLfN513E5t4xhG8ycDFVRuoSEMWDALSix2RPVPUbMPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465314;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JHLcflbo38/tk/y9gz3RGgmLh+0Oe401AIcKGUHOc4k=;
	b=eqKeLB1KAlJsXu2e6O3MwnTMgTL2zh/+0vgtggEwt8eUj5xUDw1s/CAQll9iQw251RqJ
	 zmzP1I8aKmZSDaSNxCFRD6s1TIKEaQYR/c3Epo78S8IrwpeVIt434mj7B6PayOr79UAa3
	 DVs/ZYbToJa/Wv0gMcNTEW7IU7tF/apsqQEaRnw23zW3BVndZCtia8Hvh/NTSjtDjIisU
	 Ad90TKJzgVG7k6Az20u1Ipn9Vwbx97g7hFADBJ4qx+FKCd0v9DMMoOConUw4iENVG9NRV
	 sMdqD0XqjsnOdojZJ2GAOkPh5vAgqYRA9BUJ7V+VnurytO9ts2ovqgzmjuiHK71aV9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=VbMMYFTM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796465314;
	bh=JHLcflbo38/tk/y9gz3RGgmLh+0Oe401AIcKGUHOc4k=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WRio3B5IBN6vSuzOXdi8A6ZttyuH4duwyhTiyZhkSskgY2GDpAL0lQRxMwrfEbf8k
	 SyH6lGaXcSXqMWQieFQtM0PBL87wyEExCnBasQETUCD6tmb3sOhFVcrNGC0cVvnUge
	 wIjzucVPLAGQLndL3MtNOIC5svTptsWAHrRnL8o2AbjlyqRQOBOZd5HWZ4/4oy9dDu
	 cQzyuDs1ScwDXaEkxscs7E/etsY4lIiiAg3IQYyQYWBcwn9pz/yw2wtscRzPo2mWhz
	 bHrrPGXBr1ZGnl/p3b6Rjker8zESlYjeWIVHcOgZecii/CNXLyI89aIKEeygyrG8yP
	 jVNVjfNUPdNSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CB6146064E;
	Sat,  5 Dec 2026 10:08:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8BAE9325
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:08:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 718BB6064E
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:08:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n70lh3m5WZwD for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 10:08:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C04F60642
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=VbMMYFTM
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8C04F60642
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:08:32 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=VbMMYFTMO8SpFZm9knAuN3+aPj4feuYKaGtwUIi/zyTpMQWL3VHO1I5hJ4HYfRhwGL4B888BqLl+XBc6L8ZGdjrQfNzHxEYywJC9PEgZGqZNyq9c56JaosuyXEMqoNE+q6+EQCD/DefMwEWX3d3v1Z898235/ZhgQDYDpPDjfdUw1+w2HtVol8sQo3cYZh5jzJULNky+onWiUeDOyA1yTXGl/vO3QaJvpuZBAeRsdiWxIlTD2ozX3PsVGDEMyEw7D8PvkJudAs9xR36LSaoUSlBPeVy9M0KQXkaweon73znxSVtud0l5+lwuVtlgw3eiM5AK+KIrtVJSWuoFQWQlCQ==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=EAO//INh6LFMYMeDKr7CCbA5EeHoHiZFkBTcjBN1bAg=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2132964975; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 10:08:28 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmgt-0000000B8Yl-2cUl;
 Sat, 05 Dec 2026 11:08:27 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Joseph Kogut <joseph.kogut@gmail.com>,  Romain
 Naour <romain.naour@gmail.com>
In-Reply-To: <20261205092329.28904-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sat, 5 Dec 2026 10:23:29 +0100")
References: <20261205092329.28904-1-bernd@kuhls.net>
Date: Sat, 05 Dec 2026 11:08:27 +0100
Message-ID: <877bhojazo.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/{mesa3d,
 mesa3d-headers}: bump version to 26.3.1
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://gitlab.freedesktop.org/mesa/mesa/-/blob/mesa-26.3.0/docs/relnotes/26.3.0.rst
 > https://lists.freedesktop.org/archives/mesa-announce/2026-November/000875.html
 > https://lists.freedesktop.org/archives/mesa-announce/2026-November/000876.html

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/157aed535a0ab19fb566e8c2f426602e4fec2d46

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
