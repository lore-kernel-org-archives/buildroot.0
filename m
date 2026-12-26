Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489C0606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gws/L+QA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyLHInDT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2375A409F1;
	Sat, 26 Dec 2026 18:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ad0lJmj_PtZ8; Sat, 26 Dec 2026 18:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EBE7F406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309461;
	b=k32JjoBu86YNpcblvdYD9It1a3NyKhn77bn/ogflZH1cOyC9mCpsxqAeBFJd1aiX1Q+i
	 csmaVi5xtB4coVW2HY3Gw1ko7w6JGs8pTMausUszoyyYgswGc5fqU5Q2U8xCFuaS9y3fG
	 /fAS+zvivdrIzNa8k+vyvHbve2MVDy2V2+2HS14ECncKvy6rSsdz55pmwPCHNyfPsMc7h
	 aeVHdbPS1+qP18uYbr84SHc11iukHtTUZUhDRYZWOYq4Ostoma+FtU0uXJtx6Xry+Ck0G
	 l5/myf4hYOTRneHwGBfN4KHO38LmmAyElGOBW1giVno/SMuqYPKPq+D6XmOvOw/wyuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309461;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+uVrMB54b2XKDDlI5lp3kbwhe+zoARPWK4V16mjfuY0=;
	b=ZxNj4FRvwDG8Yni4XU0no8JguMuP0jJ6rFsHoLHCO8a8iiseChIpa6t7rQ4BgYnB/M97
	 xdm9r01KcQ7H9m/E0ws3iOPugCP/cl2SUaXqgkidleRaD9TNzOx11jPYvtwQTOO2lVbHN
	 ijKfWDBD6HzXJ8CHDaXHeUszMy6ZmvPaJsz/pQ8yUHFN0lVQGC/5g5PrvBoBIXKQny3go
	 WvbWSDVk2xmbHMzNg0WVZBntGi6iXtB8StddLJT1mGM4M1ApU7a48+mOQCl+EGOmbAqmz
	 1nUphzh3iTEtrKgKcZUyW1bFRLB4Self4ixTveT65o6H5h7Wf4iFeVKdCQIz2K7dflA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309461;
	bh=+uVrMB54b2XKDDlI5lp3kbwhe+zoARPWK4V16mjfuY0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gws/L+QAx+iLmU1/eh2f4WOTuYo+1coT4fL7sqF8pRK6oqIjMbJ0f2pcGo4PJJGbk
	 jQyfYCJnuxYz+kQhvd4j0YUBKvBURlkeyNG/fg8pouOHGlCSLMZgDK0hKIGbUdO1iH
	 9u1QLgnb6FSPkavmvb030MBvwHV/PND101QPKPsjl0QRJKk4q975m3vw4hNEw9QPyY
	 zwsam4aZm99drSyYfc1QhDUyw0iW+ODwju7/uyHBMgZk8rqXTZz4UhqAg491tnVy1U
	 akDq6cgeRBzo2sPoQPsjHOW8GqpR34KJTm/okomt0f6k+YgM/9RM1J8LQG7p6MBNoQ
	 409L7h8n9RFZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EBE7F406B2;
	Sat, 26 Dec 2026 18:24:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FEC622B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F70A40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cleRESR7-9X9 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EAE734004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kyLHInDT
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EAE734004D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:15 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so1646214f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309454; x=1798914254; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mv+xVh2OZZYkXv1I6dOR7NNMnefeOLe9jkuB9doK6K0=;
 b=kyLHInDTwrzS1UBE90b2cXqXocvkmRiuZQFhnw4iXQ3ISkFeLpOXaX/HpR5HwkjVQx
 k3hd/SSv/69tsgjOq9QNT+YF8BUsuxQCLIATaSRAXebY8TzIU6Xg4V6irOGo/PyEsol4
 LOC18zuh+ofcbUMAPl7/SPbF7XX+a9EKWGyJOYQfWhjJwy2j3GcVem8b7bxZfDH7kuNu
 rY1HcJq0etm2yTI6qJ5USF4jLzy/VjUFyhJaAHKIx9vsuC+s52KjW622ha+W/dPh+Cwt
 miSfEecNeIdOyGjDb0cm4eroPzplFyJBvxi+7Q30cOBb+qpnm1fuxpat+oQ94T3PWzRr
 d/PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309454; x=1798914254;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mv+xVh2OZZYkXv1I6dOR7NNMnefeOLe9jkuB9doK6K0=;
 b=SGCGi5noS/az0U+OU8MR/DhtT4A2gyisSQE52MKbtcwtcGLbrxuOJpzy22qee9HJRO
 FQQXtSEOWAIuKY0kTNYVoss+GD0WU5OESP8qlM6oOoMBLyGLsZw1Xxl6F8fJIzA7/tHi
 bTQNSlSyKL0DqBOVSK4dINWiWi1FxGeSA5bsdgtflZhHja9CuQ07epyLx1LylDjWR3jr
 mk9MH6Dwi5koa0Pn7NpZ+Z7lYxgbOCMG9FSDZLR+MVTxwBFdzEodtIYC9j5cQg9m5AdJ
 IBZW0YeSfzqb3AQ5hvwgDSiJBEd10FG3k2tCU8p6FfFKophSU8Uwl5du03Db1T+3HEaG
 myDg==
X-Gm-Message-State: AB4q+uGzBZ5llixAQUaZwvc2p/SBIWG4GbdO/RIpGHQfURU6wsYBTdVq
 6j1euJy4apFC/zUfIRfrmQYE6em1KKJsKmJtlbnOJlsqrQ8A0LvtPQpXtEQQjZMm
X-Gm-Gg: AZFdTZd+Ln7q841IfFtlB5CWp5uxXGSnu2XcKFN2zwvkec9rliTDIgogvLz8OPyztoG
 NlxCXRSgFiWgPilf7MU5c8qXU5z/CbNug3SkN6F4caR8Kajp89XPk04jSVK0mjwOsV+xiiaU5oc
 DBPXJjC6nL8+A/oqe3v/vsnAhG8tFV8djbmNunjU5jlquWwlLQ3yOp2AGnZkL2fO0W9rhqs7qM3
 LuCLTXhvS/FEhJk5buM5ZYcNfmursKrzQcT7VlO58oudabEeD+3Cu7e5JJBCPaWbm4ANPEi5VzW
 vcS50n16z2fV5exeMoRkgX8BwzToP93m0GRWB4GTeGizh9ntf3yqZkkfvThxAcZgkuxJsvutpvw
 1Obd75egK+oUbSzGlyfcnX2sSiNfUUnubyb7Gqrn28dnB0U3tSWTYSqDnC4fJe68zSzro0w1uHu
 u5Z+wDnGpPbs3HIfVniu6BPpqpRd1l6hn0MIuLVFlrrqbMk4VBa7HGn5zz9ZbkZIeaH1/AU6ENM
 3NBMCUZO9If3aTLsfG80wJybB4g73EjU/7WeBnJ33mlqcfKa92hAmM2g4T8HbJhFSKhdXL4rDZH
 OvScmeMdqOQBinPkH8+exfuDdADTOG9i6Mt+ZshH5o8ajwvdKAK3rIFBTDW5kgFVml6gVt3T
X-Received: by 2002:a05:6000:310a:b0:4a4:14db:233b with SMTP id
 ffacd0b85a97d-4f00dbfdb19mr24359238f8f.12.1798309453736; 
 Sat, 26 Dec 2026 10:24:13 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:28 +0100
Message-ID: <20261226182332.679010-15-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 15/19] configs/sipeed_licheepi_4a: fix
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
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGRlZmNvbmZpZyB1c2VzIGdjYyAxNSwgd2hlcmUgQzIzIGlzIHRoZSBkZWZhdWx0LiBUaGUg
dmVuZG9yIE9wZW5TQkkKZGVmaW5lcyBpdHMgb3duIGJvb2wgdHlwZSwgd2hpY2ggaXMgYW4gZXJy
b3Igd2l0aCBDMjMuCgpCYWNrcG9ydCB0aGUgdXBzdHJlYW0gcGF0Y2ggdGhhdCBzZXRzIHRoZSBD
IHN0YW5kYXJkIHRvIGdudTExLgoKRml4ZXM6CgogIGluY2x1ZGUvc2JpL3NiaV90eXBlcy5oOjQ3
OjMzOiBlcnJvcjog4oCYYm9vbOKAmSBjYW5ub3QgYmUgZGVmaW5lZCB2aWEg4oCYdHlwZWRlZuKA
mQoKQmFja3BvcnQgdG86IDIwMjYuMTEueAoKRml4ZXM6IDJhMWIyMDMwYzczYSAoImNvbmZpZ3Mv
c2lwZWVkX2xpY2hlZXBpXzRhX2RlZmNvbmZpZzogZ2xpYmMgbmVlZHMgZ2NjID49IDE1IikKU2ln
bmVkLW9mZi1ieTogQW5nZWxvIENvbXBhZ251Y2NpIDxhbmdlbG8uY29tcGFnbnVjY2lAZ21haWwu
Y29tPgpUZXN0ZWQtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5n
aW5lZXJpbmcuY29tPgotLS0KQ2hhbmdlcyB2MSAtPiB2MjoKLSBhZGQgYSBGaXhlczogdGFnIGZv
ciB0aGUgY29tbWl0IHRoYXQgbW92ZWQgdGhlIGRlZmNvbmZpZyB0byBnY2MgMTUKICBbR2l1bGlv
IEJlbmV0dGldCi0gYWRkIHRoZSBicmFuY2ggdG8gYmFja3BvcnQgdG8KLSBhZGQgdGhlIFRlc3Rl
ZC1ieSB0YWcsIGZvciB0aGUgYnVpbGQgb2YgT3BlblNCSSB3aXRoIGdjYyAxNQoKTm90IHJ1biBv
biB0aGUgcmVhbCBib2FyZCwgYSB0ZXN0IGlzIHdlbGNvbWUuCgpTdXBlcnNlZGVkOiBodHRwczov
L3BhdGNod29yay5idWlsZHJvb3Qub3JnL3Byb2plY3QvYnVpbGRyb290L3BhdGNoLzIwMjYxMjI2
MTYzODQwLjM5NzcwNy0xNi1hbmdlbG8uY29tcGFnbnVjY2lAZ21haWwuY29tLwoKIC4uLi1kZWZp
bmUtQy1sYW5ndWFnZS1zdGFuZGFyZC10by1nbnUxMS5wYXRjaCB8IDM2ICsrKysrKysrKysrKysr
KysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzNiBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2
NDQgYm9hcmQvc2lwZWVkL2xpY2hlZXBpXzRhL3BhdGNoZXMvb3BlbnNiaS8wMDAxLU1ha2VmaWxl
LWRlZmluZS1DLWxhbmd1YWdlLXN0YW5kYXJkLXRvLWdudTExLnBhdGNoCgpkaWZmIC0tZ2l0IGEv
Ym9hcmQvc2lwZWVkL2xpY2hlZXBpXzRhL3BhdGNoZXMvb3BlbnNiaS8wMDAxLU1ha2VmaWxlLWRl
ZmluZS1DLWxhbmd1YWdlLXN0YW5kYXJkLXRvLWdudTExLnBhdGNoIGIvYm9hcmQvc2lwZWVkL2xp
Y2hlZXBpXzRhL3BhdGNoZXMvb3BlbnNiaS8wMDAxLU1ha2VmaWxlLWRlZmluZS1DLWxhbmd1YWdl
LXN0YW5kYXJkLXRvLWdudTExLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAw
MDAwMDAuLjYwMjljODYxMjEKLS0tIC9kZXYvbnVsbAorKysgYi9ib2FyZC9zaXBlZWQvbGljaGVl
cGlfNGEvcGF0Y2hlcy9vcGVuc2JpLzAwMDEtTWFrZWZpbGUtZGVmaW5lLUMtbGFuZ3VhZ2Utc3Rh
bmRhcmQtdG8tZ251MTEucGF0Y2gKQEAgLTAsMCArMSwzNiBAQAorRnJvbSAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJv
bTogVmxhZGltaXIgS29uZHJhdGlldiA8dmxhZGltaXIua29uZHJhdGlldkBtb2JpbGV5ZS5jb20+
CitEYXRlOiBUaHUsIDEzIE5vdiAyMDI1IDEwOjE2OjQ4ICswMjAwCitTdWJqZWN0OiBbUEFUQ0hd
IE1ha2VmaWxlOiBkZWZpbmUgQyBsYW5ndWFnZSBzdGFuZGFyZCB0byAiZ251MTEiCisKK0MgbGFu
Z3VhZ2Ugc3RhbmRhcmQgd2FzIG5vdCBzcGVjaWZpZWQsIGltcGx5aW5nIGRlZmF1bHQgdGhhdCBp
cworZGVwZW5kaW5nIG9uIHRoZSBjb21waWxlciB2ZXJzaW9uLiBGb3JjZSAiZ251MTEiLCBzYW1l
IGFzIGZvciB0aGUKK0xpbnV4IGtlcm5lbAorCitTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBLb25k
cmF0aWV2IDx2bGFkaW1pci5rb25kcmF0aWV2QG1vYmlsZXllLmNvbT4KK1Jldmlld2VkLWJ5OiBB
bnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgorTGluazogaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvci8yMDI1MTExMzA4MTY0OC4yNzA4OTkwLTEtdmxhZGltaXIua29uZHJhdGlldkBtb2Jp
bGV5ZS5jb20KK1NpZ25lZC1vZmYtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+
CisKK1Vwc3RyZWFtOiBodHRwczovL2dpdGh1Yi5jb20vcmlzY3Ytc29mdHdhcmUtc3JjL29wZW5z
YmkvY29tbWl0LzgyNWQwZTkxOGE5ZTQxY2M1NzA5N2E4Y2I5MTNmMjY1NTA2OTk5MTEKK1tBbmdl
bG86IHJlYmFzZSBvbiB0aGUgdmVuZG9yIHZlcnNpb25dCitTaWduZWQtb2ZmLWJ5OiBBbmdlbG8g
Q29tcGFnbnVjY2kgPGFuZ2Vsby5jb21wYWdudWNjaUBnbWFpbC5jb20+CistLS0KKyBNYWtlZmls
ZSB8IDEgKworIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQorCitkaWZmIC0tZ2l0IGEv
TWFrZWZpbGUgYi9NYWtlZmlsZQoraW5kZXggOWFkNTk5Yi4uZWQxNDM0MyAxMDA2NDQKKy0tLSBh
L01ha2VmaWxlCisrKysgYi9NYWtlZmlsZQorQEAgLTIxMiw2ICsyMTIsNyBAQCBHRU5GTEFHUwkr
PQkkKGZpcm13YXJlLWdlbmZsYWdzLXkpCisgCisgQ0ZMQUdTCQk9CS1nIC1XYWxsIC1XZXJyb3Ig
LWZmcmVlc3RhbmRpbmcgLW5vc3RkbGliIC1mbm8tc3RhY2stcHJvdGVjdG9yIC1mbm8tc3RyaWN0
LWFsaWFzaW5nIC1PMgorIENGTEFHUwkJKz0JLWZuby1vbWl0LWZyYW1lLXBvaW50ZXIgLWZuby1v
cHRpbWl6ZS1zaWJsaW5nLWNhbGxzCisrQ0ZMQUdTCQkrPQktc3RkPWdudTExCisgQ0ZMQUdTCQkr
PQktbW5vLXNhdmUtcmVzdG9yZSAtbXN0cmljdC1hbGlnbgorIENGTEFHUwkJKz0JLW1hYmk9JChQ
TEFURk9STV9SSVNDVl9BQkkpIC1tYXJjaD0kKFBMQVRGT1JNX1JJU0NWX0lTQSkKKyBDRkxBR1MJ
CSs9CS1tY21vZGVsPSQoUExBVEZPUk1fUklTQ1ZfQ09ERV9NT0RFTCkKKy0tIAorMi41My4wCisK
LS0gCjIuNTMuMAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczov
L2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
