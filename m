Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47781606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SRt1QzCh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LPAm2Ayl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 884A960B61;
	Thu, 24 Dec 2026 10:18:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qo2aYaMeiyUc; Thu, 24 Dec 2026 10:18:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0BD5260B19
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798107481;
	b=FAsqUALtD2tC6jUGKpH4UhZzf/TlZ4dxd0CK01itHfUDKHx9j3vjC6n6vfJ2N9V3kYvM
	 WkNnZ933NJz8eGTVKkF3eEbQbd//3t/BS/fS75LLIAmIjRe/bA/eutUv39KttZsBqbQxb
	 NZD88JEyAsqm/kqOjDd6ZZ4RuAUEtxJj7PiJ4AU0XUrQj34sl5OsLZ0YUvQjUGrNAnMl0
	 UPr1YJjtDk3Iebxc+1IVNocCfBav9ekiFDkUiioAg5Bs/XL8FVjEZamZQzpFuTYf/MFMH
	 whL4/kWOqpnzfXIiAQ3OjOGE/vN8DgMZ3ukmExbKwteUFYtXpx+/jWR833OeiwqNLqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798107481;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Mime-Version:Date:Message-Id:References:Cc:
	 In-Reply-To:To:X-Mailer:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kBBVzcDGl/gsnSjwZt0S2uPIu4JgJtIi7P+9V1HacUU=;
	b=qJwYXO5VI0MvA77QMJB0FSnKWfRYzCBSlsx//voiCXcZiEe0mOzw7gJnLYPI8wY/9Ywg
	 XmWO3SxiZWZy5rAad3P9iah4h/qR3+LBFQNCiUnd3OvZUkCPJ6W4b9emhh45E8D4IP6m9
	 aKSIGvenEbxHwaTGlbuxex7zyWaaeEVhDgUVzbOvfWcYj6zJhNRbrRhQRDXDbH0dKcPnn
	 D0P116Vs9EPMGWYgGa6U1fazyV+Hw690Ja1qJOJ8/3B+Z/0skXAsP+cQgWQm/C5gyy4HY
	 NlmFIU1EKTe4Eqsn5kWnjqvJdi3j5Ah+XyJfZDbmyoXCiA7r8TGc+6+Vsn64nR5YS8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798107481;
	bh=kBBVzcDGl/gsnSjwZt0S2uPIu4JgJtIi7P+9V1HacUU=;
	h=From:Date:References:Cc:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SRt1QzChU0ysNxfoXoqjsYTPCSym88ZZ6sAiB6QuIc5rloLdGE0ywdRCKCXpRDbNc
	 CokmLdNGfjhjrttgzuEawulwVHYHJaWeIeoJOxJyUKEGhBJjIHJH5fWB2FOnwgKu6y
	 ldHI1abBqlNQgrEo81o5TgvcJA302qRsSDtnWYYPkwNPuW7+Tk8otQDFyn0qqkPw50
	 WwijA7gssJ2+ibyjdY0/6LpwNlpIoC+0uGrmHBfJKw0T2IwepJxwcQP5hSG5NSxhIJ
	 LOeESIdRi5TbXHSQE49/T8uqvCResSrOWj8A54gKNFpOfxS/PmBSIP49B5n2wb7G+Y
	 UuHbnUy6W3QgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BD5260B19;
	Thu, 24 Dec 2026 10:18:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 762663A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:17:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6624940D52
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:17:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-XmW8vGlPvD for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:17:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0B99C40D4F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LPAm2Ayl
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B99C40D4F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:17:54 +0000 (UTC)
Received: from smtpclient.apple ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id gftPxXmqS83fQgftPxdotD; Thu, 24 Dec 2026 11:17:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798107471; bh=NM2k3T86SNdgpqPpHMu+dOrZta+BuaCOH8Rdhv9dr+k=;
 h=Content-Type:From:Mime-Version:Subject:Date:To;
 b=LPAm2AylDLNw0QRucIKnYGmpGbcU66MhkzRS7GxsYXM+JE3TQBvC0lsIKfG0vxltx
 rq46ouS0PvLPsxENxWt4O44oLuNStGpG6aVYKvpJp//tMMymF4BcSB9FYnR7jjp13z
 xXt44T8gDSI45NDPf9gLzWCJtAXxy/Q90yft8gChH7MDZbrVCeTTgOg0xprHnXrrqA
 yFuIJ4DWYXWs0CfOMA40J+1pWAhWMRDrMEz7MrM5Qb8NceqjMokA1nwCT3LT+LsY2k
 coiT7JQ+ksgcLyCkceo7K3/I/AkikMvYyO6D4YbmjhyGDZTZtTdI8HrZfAD4jiHGxH
 QnG27mNgGgtRQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Thu, 24 Dec 2026 11:17:51 +0100
Message-Id: <0A9367B5-1E90-4DCE-8572-4E105736CC89@benettiengineering.com>
References: <DNSVG8H14ZAI.2G911765EBZEA@bootlin.com>
Cc: =?utf-8?Q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>,
 buildroot@buildroot.org
In-Reply-To: <DNSVG8H14ZAI.2G911765EBZEA@bootlin.com>
To: =?utf-8?Q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: iPhone Mail (24C101)
X-CMAE-Envelope: MS4xfBsvnLqh+NZrYIgMNhM/II+yr0ALR7Ho2lFO6rSRt2fpYvqfZbjlS7vADe3IwUhoUJWK9AQVaQvN41cEghZHNpEdxpoq010cbLoDhra9KUlrclWF2Iz6
 uvRhkY3RErCJo7gXGDwl2xl5KvLc0oENO5IMFU2IdHxUUqak0T2uR7EOF/WIgTmE9g9SrCEKdKmdnfj0/k9MN5l4/QDSsicbvXG4uhZkcy3YCUMwYZjCAKs1
 eXi09opejSUMGhjn1jF4V3Nka6tl5iIw3CwOnIc1w40=
Subject: Re: [Buildroot] [PATCH v3 4/5] package/compliance-as-code: new
 package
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	UNWANTED_DEVICE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cgo+IElsIGdpb3JubyAyNCBkaWMgMjAyNiwgYWxsZSBvcmUgMTA6NTYsIEFsZXhpcyBMb3Rob3LD
qSA8YWxleGlzLmxvdGhvcmVAYm9vdGxpbi5jb20+IGhhIHNjcml0dG86Cj4gCj4g77u/SGkgR2l1
bGlvLAo+IAo+IHRoYW5rcyBhIGxvdCBmb3IgcmV2aWV3aW5nIGFuZCB0ZXN0aW5nIG15IHBhdGNo
ZXMsIGJvdGggb24gQ29DIGFuZCB0aGUKPiBweXRob24gcGFja2FnZXMgOikKPiAKPj4gT24gVGh1
IERlYyAyNCwgMjAyNiBhdCAxOjAzIEFNIENFVCwgR2l1bGlvIEJlbmV0dGkgd3JvdGU6Cj4+IEhp
IEFsZXhpcywKPj4gCj4+PiArICAgIHNlbGVjdCBCUjJfUEFDS0FHRV9PUEVOU0NBUAo+PiAKPj4g
SSByZWJhc2VkIHRoZSBERVZFTE9QRVJTIGVudHJ5IGFuZCByYW4gb2xkZGVmY29uZmlnIHdpdGgg
eDg2LTY0IHVDbGliYwo+PiBhbmQgQlIyX1BUSFJFQURTX05PTkU9eS4gS2NvbmZpZyB3YXJuZWQg
YWJvdXQgdW5tZXQgZGlyZWN0IGRlcGVuZGVuY2llcwo+PiBmb3IgT3BlblNDQVAuIFBsZWFzZSBm
b2xsb3cgdGhlIGN1cnJlbnQgT3BlblNDQVAgY29uc3RyYWludHMsIGluY2x1ZGluZwo+PiBOUFRM
LCBHQ0MgPj0gNyBhbmQgYXRvbWljcywgYW5kIHVwZGF0ZSB0aGUgY29tbWVudCBhY2NvcmRpbmds
eS4gVGhlCj4+IGxpYmdwZy1lcnJvciBhcmNoaXRlY3R1cmUgY2hlY2sgbm8gbG9uZ2VyIG1hdGNo
ZXMgT3BlblNDQVAuCj4+IAo+Pj4gK0NPTVBMSUFOQ0VfQVNfQ09ERV9WRVJTSU9OID0gMC4xLjc3
Cj4+IAo+PiBJIHJhbiBUZXN0Q29tcGxpYW5jZUFzQ29kZSBmcm9tIDUvNSBvbiBtYXN0ZXIuIEdl
bmVyYXRpbmcKPj4gZGViaWFuMTIvcHJvZHVjdC55bWwgZmFpbGVkIGJlY2F1c2Ugc3NnL3JlcXVp
cmVtZW50X3NwZWNzLnB5IGltcG9ydHMKPj4gcGtnX3Jlc291cmNlcywgd2hpY2ggaXMgYWJzZW50
IHdpdGggaG9zdCBzZXR1cHRvb2xzIDg0LjIuMS4gSSBhcHBsaWVkCj4+IHRoZSBmb2xsb3dpbmcg
dXBzdHJlYW0gY2hhbmdlIHRvIHRoZSBleHRyYWN0ZWQgMC4xLjc3IHRyZWUgYW5kIHJlcmFuIHRo
ZQo+PiB0ZXN0IHN1Y2Nlc3NmdWxseS4gQ291bGQgeW91IGJhY2twb3J0IGl0IG9yIHVzZSBhIHJl
bGVhc2UgdGhhdCBpbmNsdWRlcwo+PiBpdD8KPj4gCj4+IGh0dHBzOi8vZ2l0aHViLmNvbS9Db21w
bGlhbmNlQXNDb2RlL2NvbnRlbnQvY29tbWl0LzEyZjI1MDNjNTE0ODQwMDVmMjlkYWQ3NWM4MDM5
NTM1MmFjOGI2NjgKPj4gCj4+PiArQ09NUExJQU5DRV9BU19DT0RFX01BS0VfT1BUUyA9IC1kCj4+
IAo+PiBUaGlzIG9wdGlvbiBiZWxvbmdzIHRvIGJ1aWxkX3Byb2R1Y3QuIFdpdGggdGhlIENNYWtl
IHBhY2thZ2UKPj4gaW5mcmFzdHJ1Y3R1cmUgaXQgcmVhY2hlcyBHTlUgbWFrZSwgd2hlcmUgLWQg
ZW5hYmxlcyBkZWJ1ZyBvdXRwdXQuIFRoZQo+PiBnZW5lcmF0ZS1zc2ctJChwKS1kcy54bWwgdGFy
Z2V0cyBhbHJlYWR5IHNlbGVjdCB0aGUgZGF0YXN0cmVhbXMgZm9yCj4+IG5hbWVkIHByb2R1Y3Rz
LiBQbGVhc2UgZHJvcCAtZCBhbmQgY2hlY2sgd2hhdCBnZXRzIGJ1aWx0IHdoZW4gdGhlCj4+IHBy
b2R1Y3QgbGlzdCBpcyBlbXB0eSwgd2hpY2ggaXMgdGhlIGRlZmF1bHQuCj4gCj4gVGhvc2Ugc2Vy
aWVzIGFyZSBtdWx0aXBsZSBtb250aHMgb2xkIHNvIEkgbmVlZCB0byByZWZyZXNoIG15IG1lbW9y
eSBvbgo+IGFsbCBvZiB0aGlzLCBJJ2xsIHJlYmFzZSB0aG9zZSBvbiBtYXN0ZXIgYW5kIHVwZGF0
ZSB0aGVtIGFjY29yZGluZ2x5LAo+IGZvbGxvd2luZyB5b3VyIHJldmlldyBhbmQgb2JzZXJ2YXRp
b25zLgo+IAo+IFRoYW5rcywgYW5kIG1lcnJ5IGVuZCBvZiB5ZWFyCgpJdOKAmXMgYSBwbGVhc3Vy
ZS4gSGF2ZSBnb29kIGhvbGlkYXlzIGFuZCBjZWxlYnJhdGlvbnMvZW5kIG9mIHllYXIhCgpHaXVs
aW8KCj4gCj4gQWxleGlzCj4gCj4+IEJlc3QgcmVnYXJkcwo+PiBHaXVsaW8KPiAKPiAKPiAKPiAK
PiAKPiAtLQo+IEFsZXhpcyBMb3Rob3LDqSwgQm9vdGxpbgo+IEVtYmVkZGVkIExpbnV4IGFuZCBL
ZXJuZWwgZW5naW5lZXJpbmcKPiBodHRwczovL2Jvb3RsaW4uY29tCj4gCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0
CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
