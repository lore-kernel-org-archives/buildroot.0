Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615FE606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=axTah5rQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UpUMw2Vl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3520E81E58;
	Sat, 12 Dec 2026 15:32:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ojeCbper1zpp; Sat, 12 Dec 2026 15:32:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32F7B812DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089559;
	b=Fou9juRB0FzlZsNuww/2MKl64DY7NID5cplkUrNReN8PxaGj+ifcMwKAhOeUCMvTAeas
	 nWdHiIyzMos4nrPwvHDw5IkIcbVX8TKUutljddXw72ORNBQvzvMRukeoPszdbCz9E+75N
	 6YcC+lICiLLX581FBgWXrxyl9Flp27Kz6kzyBr3fqGkhLsRt+icGVbQ6WoDgXllNdGnv+
	 oym4SvpscDGOBqfw9CW6qRwLHyGnAiCl3ztMxCY0Be83A6V7zxx5UyQflFLGN8NEoHvWT
	 nrsVAR++L2Ifg4OMJQUZSEtaq6//N8tat8CRtR+39eKwhi9YtOF95GyExCoodp9IlwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089559;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZdQNsZyE3m8lOKgd6FMHnZXSo2vutjOkktw5MIXwcBM=;
	b=GB8C4+xqmH22LtimANbJdcvC5Zj0R0ZM7YDplICtHXlZxUy0IHvjX1Wm2mqIwchkllBc
	 LVtDr1YhJ/9uexq0sils0ps4w0veiCzx7VyzYuloNfu6STLYvtNPTWmEju87qC8JtQahe
	 V2K3wDcadXYW5dlg8ADN0gXA7oGAM8CoJwnU6Z55HKewLUPHMxYOUQinRRdzKPwZ6igQr
	 IdlqC5eRRcwDkutk9OUBy5Qfstnb58JLh2x/W140xIpNQBgznvQCCYnEv5oWQDGzWxV1K
	 haPb6nW7N8NTrr5bF5+B8Imeb6GyX5FAxeE5EENY4PboQQ455hKkQqCvovVsrH3GWCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089559;
	bh=ZdQNsZyE3m8lOKgd6FMHnZXSo2vutjOkktw5MIXwcBM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=axTah5rQitcSSPk7MkCZbynHqhX2fteVS86dLQqSWP4HUAWodsZ2tx+jiMBALbavP
	 6uISbI9+xv6taYjYbGV6xieN2+Xs9C3Gql9qAHEOnUToY4U0P9oSWAYOrkLSYPzVjb
	 dAOf4/WEW2DuNzHltUsI0937wPMTPZpAmn/4sA6lEN1G2rEig5jK871RYz5Wf0+tMT
	 w7bNOzRZGxOfh60EL2XdMuHcX7coWSVznNATe0ajRsW8J0ER5BARTD3RhIV7QscRCJ
	 f420vAw9eaPxKynCvFHlrkA5vyUf3+WqiToUrG+pRAmV8rx6ZickYMTotEBmkadjAZ
	 IoTBxsP1wPfsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32F7B812DC;
	Sat, 12 Dec 2026 15:32:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CB6C25E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5299840C24
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BOUPeT8U41g1 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:32:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 40DC040BC0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UpUMw2Vl
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 40DC040BC0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:35 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP5NxoRmqPJBKcP5Nxbn6f; Sat, 12 Dec 2026 16:32:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089553; bh=7rCZEpoZjFAuxrdOmsdUBXQu5hPzh5SXxS7iQRAb0bM=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=UpUMw2Vl+iwIW8q0lAFzvsYbqj+xkI7bKTJSWAcCr7cKKyAwRKpOkpIYPZlEkZ7wD
 V+b+UNUz1CNjb/9mZlF9Lrm251QaYzvz3RkH7ZeFP26GqBoz1YHj5JrhvCXbdwZBih
 WTC44bfZSDT7GHbM9y06F+VQ+0DltjK+xwEInFcBKWKWYpGXeHPGK7mjpN1/duRZcq
 JW3ot1M9pDECRGRwYx26+62juqzi5WqCe/ta4+wTWILDd0irQlEsj6hB15hK0EKVh0
 fFVKUR5QYJz2fu0HUXAiEa4iyt1TU0iAZTOM0S4eA5ReO8lTHeDBc4t3UPf9FDmatK
 Y2tZ1ESH+RWSw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>
Cc: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:32:32 +0100
Message-ID: <20261212153233.1591455-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250124092554.1547973-2-gael.portay+rtone@gmail.com>
References: <20250124092554.1547973-2-gael.portay+rtone@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHeG+qM9nkM4Gt8mvr/93M5zlK2jDj7rm36tpYkOzPEmyDuyspCBxyQIRuBICpKhfuHRbCNxlytKX+EQrDo4CsqdSI4i5IAcCtH6YhuKWfc+Qx/lft7O
 cRHJLwciSSHLzNJ1olpomB7VnnKjlODqGTQn6fNlF/REUsxQj5DGmXXhqsOlShhtt2Uct0hU29yU16DJkfbaLHBNKUy3pQJSAZpoNAuCyvdDE9j7VR7sqibQ
 h2pO3mqZWU92SgJf/rs/SSSLmo4eTd9eSHXDUy8ybRA=
Subject: Re: [Buildroot] [PATCH 2/2] package/openssh: split sftp-server from
 server programs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2HDq2wsCgpPbiAyNC8wMS8yNSAxMDoyNSwgR2HDq2wgUE9SVEFZIHdyb3RlOgo+ICtjb25m
aWcgQlIyX1BBQ0tBR0VfT1BFTlNTSF9TRlRQX1NFUlZFUgo+ICsJYm9vbCAic2Z0cCBzZXJ2ZXIi
Cj4gKwlkZWZhdWx0IHkKPiArCXNlbGVjdCBCUjJfUEFDS0FHRV9MSUJYQ1JZUFQgaWYgQlIyX1RP
T0xDSEFJTl9VU0VTX0dMSUJDCgpzZnRwLXNlcnZlciBkb2Vzbid0IGNhbGwgY3J5cHQoKS4gSW4g
YW55IGNhc2UsIGFmdGVyIGNvbW1pdCA5MTM1MTJlMzAyCigicGFja2FnZS9vcGVuc3NoOiBlbnN1
cmUgbGlieGNyeXB0IGlzIGVuYWJsZWQgdG8gcHJvdmlkZSBhIGNyeXB0KCkKaW1wbGVtZW50YXRp
b24iKSB0aGUgc2VsZWN0IGxpdmVzIG9uIEJSMl9QQUNLQUdFX09QRU5TU0ggaXRzZWxmLCBzbwpw
bGVhc2UgZHJvcCBpdCBmcm9tIGhlcmUgd2hlbiB5b3UgcmViYXNlLgoKVGhlIHBhdGNoIGRvZXNu
J3QgYXBwbHkgb24gbWFzdGVyIGFueW1vcmU6IHNpbmNlIDEwLjAsCk9QRU5TU0hfSU5TVEFMTF9T
RVJWRVJfUFJPR1JBTVMgYWxzbyBpbnN0YWxscyBzc2hkLWF1dGgsIHJpZ2h0IG5leHQgdG8KdGhl
IHNmdHAtc2VydmVyIGxpbmUgeW91IHJlbW92ZS4gSSByZXNvbHZlZCB0aGF0IGxvY2FsbHkgKGtl
ZXBpbmcKc3NoZC1hdXRoIGluIHRoZSBzZXJ2ZXIgcHJvZ3JhbXMpIGFuZCBidWlsZC10ZXN0ZWQg
dGhlIHNlcmllcyB3aXRoCnV0aWxzL3Rlc3QtcGtnIG9uIHRoZSBkZWZhdWx0IHRvb2xjaGFpbiBz
ZXQsIHdpdGggZHJvcGJlYXIgcGx1cwpvcGVuc3NoIHdpdGggb25seSB0aGlzIG9wdGlvbiBlbmFi
bGVkIChjbGllbnQsIHNlcnZlciBhbmQga2V5IHV0aWxzCm9mZikuIEFsbCBidWlsZHMgcGFzcyAo
YXJtdjdtLXVjbGliYyBpcyBza2lwcGVkLCBubyBNTVUpLiBUaGUgdGFyZ2V0Cm9ubHkgZ2V0cyAv
dXNyL2xpYmV4ZWMvc2Z0cC1zZXJ2ZXIsIHdpdGggbm8gc3NoZCwgc3NoZC1zZXNzaW9uIG9yIHNz
aGQKaW5pdCBzY3JpcHQuIFRoYXQgaXMgYWxzbyB0aGUgcGF0aCBkcm9wYmVhciB1c2VzIGZvciBp
dHMgc2Z0cApzdWJzeXN0ZW0gYnkgZGVmYXVsdCwgc28gdGhlIHVzZSBjYXNlIGZyb20geW91ciBj
b21taXQgbG9nIHdvcmtzLgoKQSBjb3VwbGUgb2YgdGhpbmdzIHRvIGNvbnNpZGVyOgoKIC0gU2lu
Y2UgT3BlblNTSCA5LjAsIHNjcCB1c2VzIHRoZSBTRlRQIHByb3RvY29sIGJ5IGRlZmF1bHQuIEEK
ICAgY29uZmlndXJhdGlvbiB3aXRoIHRoZSBzZXJ2ZXIgZW5hYmxlZCBhbmQgdGhpcyBvcHRpb24g
ZGlzYWJsZWQgd291bGQKICAgYnJlYWsgYm90aCBzY3AgYW5kIHNmdHAgdG8gdGhlIHRhcmdldC4g
UGxlYXNlIG1lbnRpb24gdGhhdCBpbiB0aGUKICAgaGVscCB0ZXh0LiBZb3UgY291bGQgYWxzbyBt
YWtlIHRoZSBvcHRpb24gZGVwZW5kIG9uLCBvciBiZSBzZWxlY3RlZAogICBieSwgc29tZXRoaW5n
LCBidXQgYSBoZWxwIG5vdGUgaXMgcHJvYmFibHkgZW5vdWdoLgoKIC0gImRlZmF1bHQgeSIgbm93
IGluc3RhbGxzIHNmdHAtc2VydmVyIGluIGNvbmZpZ3VyYXRpb25zIHRoYXQgZGlzYWJsZWQKICAg
dGhlIE9wZW5TU0ggc2VydmVyLCB3aGljaCB0aGV5IGRpZG4ndCBnZXQgYmVmb3JlLiBDb3VsZCB5
b3UgdXNlCiAgICJkZWZhdWx0IHkgaWYgQlIyX1BBQ0tBR0VfT1BFTlNTSF9TRVJWRVIiIGluc3Rl
YWQsIHNvIHRoYXQgZXhpc3RpbmcKICAgY29uZmlndXJhdGlvbnMga2VlcCB0aGUgc2FtZSByZXN1
bHQ/Cgo+ICsJICBTRlRQIFNlcnZlciBwcm9ncmFtLgoKUGxlYXNlIGV4cGFuZCB0aGUgaGVscCBh
IGJpdCwgZS5nLiAiSW5zdGFsbCB0aGUgc2Z0cC1zZXJ2ZXIgc3Vic3lzdGVtCnByb2dyYW0uIEl0
IGNhbiBiZSB1c2VkIHdpdGggYW5vdGhlciBTU0ggc2VydmVyIHN1Y2ggYXMgZHJvcGJlYXIuIgpU
aGF0IGlzIGV4YWN0bHkgdGhlIHVzZSBjYXNlIGZyb20geW91ciBjb21taXQgbG9nLgoKQmVzdCBy
ZWdhcmRzLApHaXVsaW8KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRw
czovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
