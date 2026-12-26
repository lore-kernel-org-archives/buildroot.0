Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09A9606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P/tIZFPO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=f3wTeOes
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B906260867;
	Sat, 26 Dec 2026 20:07:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2PzYLbIE7AdP; Sat, 26 Dec 2026 20:07:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3FA456069E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315636;
	b=n0KCcqg2/BQFmgBAAk3PeOavb4n3DqS5BIpttRkUPF0TDq/m1mGq+UVS7H9rWHW4bZkM
	 4278Y+188FcoLGRdZPc1LASSNbR++gofu53tQofzNRb/CiBiI3S99zZ979itb2B2xJnIO
	 8378vhgTt6Vk0zGVRD7yd/cWqTnhrQvVCYIGSih7Xxw1FgVw2fnqmCnas3c4Ez1GUHmB/
	 B9mpMiu114sWNXMQXpVWF31yUT/PnIHLuZOafT+zf5nQtCYPsB3Zj7ChUP5BItqGhiBsF
	 ilqjMQzVrDYOWugOK1+Hapb4N2vKZN6XKGM27LeSBV95r8iyI7zHlKuvgdNlTTxg8rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=SsgJ0KuEXjnbbiea8faCbEt7Ip1GkZ7nJG3EXp4h6XiMDCqMyG4BjUIrktZ+VppidVnr
	 Ij0Jui7t2wulWowLrdbqYGhgBNlWZcAPnRIAftR6+xlhaGSI5iuVwunxaw5rohGNhi8yq
	 OayB42dVYYnhl8/4RfKWW9pl8A90Nal3aVdBqH/hxGMKgV0FSOabURJ7uZtz6QO38hhXk
	 ++2hxnrtDC/SkbzjBCNvfU/i+d1p7KmgQda4Apf84MhpghEtrdoqSA/g/oZz1ZfZBLgXJ
	 ItCpOOWJ83fpb2N/QORtmQfsco1xmjNDPhmXKJuxUDbn3cq/qSY1u1VKwAbOqSsUB7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315636;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P/tIZFPOEf7Op91SbQnjKDh0QBP+jHwSrCVSdj8BZ6VXdDqW4PpE6ymagoUl+T77h
	 wY432LFIjIu3E5qU9aixzy5OP3aWdD8lQhqBcNwd1fZqRMlNhT9EfyNg9C4ME6Jj2Y
	 4MSygGJbRqq65mAHN1+QDK40I6p6C+pfZtxD+vUIYuQCSccGQXXXOPET7+dMb9eFc+
	 BlJgoI5ZbfNhtyuEF+dIbmON1k7TVDYXJKlZztK31a47kZeZlJAd1/5HypEi8F2+3n
	 zMvT4cWfUn3eCETnphLFBwu/z3RtlYaDr6n8Vqb0YwZtcRd+GwjJleVsa8QmNTfoZi
	 RG/PWti0UYexQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FA456069E;
	Sat, 26 Dec 2026 20:07:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BA1AAD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB4EA40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HT-DUw03MBQg for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D96DB40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=f3wTeOes
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D96DB40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:09 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2kx9vAxct6mhY2nxJEsb; Sat, 26 Dec 2026 21:07:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315629; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=f3wTeOesDW3npYEOeHTEqb9m+L2i9KoVgmg+uXgAb+hBKGZgzm24ls71qKJgoUMBn
 93x02UpEhrIk74KPnXo/3W0+bsCGEjIINf/gJ64UYaTpZ0Zr5wiB+2QJFjNxFsnxvC
 8+qj6cRB0zaK5FrYY4RJdGvqhfLiT2WTurFAjHw+AWwznk0SFaYaKEWs2R3l05m3x/
 H7dkUgnAi2oKhagCB8jqnyzMlRYkoOLGK4lvf5HUy+Yn+YRo+rcOdFmk5scF5NdLaT
 b6l1GX91ihQkHD0dmvEVQsyB0R3+rZF2CujmUhQBKtAXAs7VyEBnkwG3SO8SC+6mKq
 4EB9OX5SnVUTg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261126110027.308073-2-adam.duskett@amarulasolutions.com>
References: <20261126110027.308073-1-adam.duskett@amarulasolutions.com>
 <20261126110027.308073-2-adam.duskett@amarulasolutions.com>
Message-ID: <179831562945.1338684.18295521836119970435@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIvcL3lVsXRzfbMkotQLqHEJjQRUq1FvV7iAobh92q6rn8B4wQJVViSt7FMWfgK1c/hdyW5TRnO2zMnk+nsgOyWOw5ItuiiHB3eenXwcPBAPZ4uu+2ht
 N3H57p+X/mW/GBP1jbwIj+LNms1yntRXq5fbhLS1iCtNJAC1JNAJ8WfaBjt7chWNSbqeEyCt2os3UOoxrm79lPdXZNN0BChU3iUgrkiX0yuCYhV5zZhZHeAK
 zgW2T1MfPJdqXUijCgl82CKJhZnxnzT3P4ZUDXNbpFmBp8IZPuUGzvxp7AO4H3e4
Subject: Re: [Buildroot] [PATCH 2/3] package/openrc: only install zsh
 completions if zsh is enabled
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

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
