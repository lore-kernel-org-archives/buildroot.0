Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79342606A68D
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BJimv0v8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51214402A2;
	Tue, 29 Dec 2026 13:19:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CA22-7WvHIof; Tue, 29 Dec 2026 13:19:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 528AB402A3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798550386;
	b=ek3MDmGB+AJOakA8htIFEd2/p7QN0iRgDFhLAiyjbhbSWO9HjU/IkZBpQRfkFTn+wA94
	 cHUWNQ8rYvuNeWM2OXEIfO7XX91tOk1mljmkbSh5oRIh2bn/N6758MUAUzR4xi1D7mUHq
	 SPEarT+8rBpUgfVW6Ao7viWNsZQRJXKDpzWcScoR2oTikVsccR/dfw1ycAesSj9hg7X6D
	 TXd3A6EZhSu4lC+L7q1E6TMGxHkprD+1XFdpPGAfgYz5jaM8An6P611J/WimAkPTRwsrS
	 v1HNVP03T54Qe0JoC9UTf7JnxsbyWYQ/BbWL0aucUEQvCilWsvupyob0tD5PRTjn3cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798550386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=3gWwqPTVaGSGEWqixWk5aOhjh5pQywN1LNRL4T4HyJk=;
	b=XqaR7K/2FPAiFhe73+8/x4k2kOgmFAZi+4CWXFjafSsgh86lsCFqpNCzO9hURJtEx2R1
	 OjHnXu0DDO84UHZLQtwsPRwwbGUDLYuQLpCriicFrB4gNlHZWqdoeSJJwE0/eOmnpFx3m
	 34giDwC9iGPNRG1yzVfxb8zxD+2TsZnhskZvdbMqzlnrNbp1cPnsY5HJOu3vx+nM4/aNw
	 JBP7AG4nXoaGfWRlY/SN+797eK6cE/VkPg3nNQHJXabQmHmI5fLQ+1zPnEkwYUGPS+TEy
	 pvBHrcYnzuruFygvWs5hzeuyZkntGMTt7q3X2BNbySmzL1dQ1kCdK8i3Mz5hB/cPFfg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798550386;
	bh=3gWwqPTVaGSGEWqixWk5aOhjh5pQywN1LNRL4T4HyJk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BJimv0v8/ta49ctwNxQ/xSaGnlKqKP3m1mwaXOALuv1YR9y82/EEqEvtfMN7Z0Ipl
	 EMYINqJQbzHvzE2zlqi0HM93060gIVRr3UEi1RCNWYjt4YkMrQ+l+AAAOq7RLgjGuH
	 UqYHlakEZpHcidnvD4LYAtZM5ig+g1lDloQasD1rGwXkGssttj/oL+T+qqBWKbco8c
	 b3VX1PL1+HN9uoUIbgWg2xuAnQkKHbKe3JozaK7ddY+3du/bAW6YPh777tFq/7xMlW
	 CBXmgWg3O9YXHuwpFJJD/BQbxh8nL5qauwwzkAZ27qm258FeLcz+igcFY+igASZtoe
	 JrgfqKOT04Adg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 528AB402A3;
	Tue, 29 Dec 2026 13:19:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 97AE743
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:19:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 891F0402A3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:19:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y5KqJ5KCs5Vh for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:19:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CA89F402A2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.91;
 helo=sender5-pp-o91.zoho.com; envelope-from=kingxukai@zohomail.com;
 receiver=<UNKNOWN> 
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com
 [165.173.182.91])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CA89F402A2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:19:40 +0000 (UTC)
Received: by smtp.zohomail.com with SMTPS id 1798550359417134.61163511315738; 
 Tue, 29 Dec 2026 05:19:19 -0800 (PST)
Message-ID: <44ab497b-90ea-4765-a594-2cd04c9b4be7@zohomail.com>
Date: Tue, 29 Dec 2026 21:19:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 Marcus Hoffmann <bubu@bubu1.eu>
References: <20261228163833.137317-1-kingxukai@zohomail.com>
 <20261228164813.137644-1-kingxukai@zohomail.com> <azN60eaZZ5pjXgrB@windsurf>
Content-Language: en-US
In-Reply-To: <azN60eaZZ5pjXgrB@windsurf>
Feedback-ID: zu08011227e553a3bb637a36ca02a75bf40000d0b243692b68d99a1ecd4aa41ea2dbbafcc5d60ca1c5ca97c3:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External
Subject: Re: [Buildroot] [PATCH v2] package/python-farama-notifications: add
 missing host-python-wheel dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Xukai Wang via buildroot <buildroot@buildroot.org>
Reply-To: Xukai Wang <kingxukai@zohomail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UGxlYXNlIGlnbm9yZSBsYXN0IGVtYWlsIHdoaWNoIG1lc3NlZCB1cCBieSBteSBlbWFpbCBjbGll
bnQuCgpPbiAyMDI2LzEyLzI5IDE3OjE5LCBUaG9tYXMgUGV0YXp6b25pIHZpYSBidWlsZHJvb3Qg
d3JvdGU6Cj4gSGVsbG8sCj4KPiBUaGFua3MgZm9yIHRoZSBwYXRjaCEgT25lIHF1ZXN0aW9uIGJl
bG93Lgo+Cj4gT24gVHVlLCBEZWMgMjksIDIwMjYgYXQgMTI6NDg6MTNBTSArMDgwMCwgWHVrYWkg
V2FuZyB2aWEgYnVpbGRyb290IHdyb3RlOgo+PiBTaW5jZSBjb21taXQgMTNiMjQyZmRhZjc3LCBo
b3N0LXB5dGhvbi1zZXR1cHRvb2xzIG5vIGxvbmdlciBkZXBlbmRzCj4+IG9uIGhvc3QtcHl0aG9u
LXdoZWVsLgo+Pgo+PiBIb3dldmVyLCBweXRob24tZmFyYW1hLW5vdGlmaWNhdGlvbnMgZXhwbGlj
aXRseSBsaXN0cyB3aGVlbCBhcyBhCj4+IGJ1aWxkIHJlcXVpcmVtZW50IGluIGl0cyBweXByb2pl
Y3QudG9tbCwgY2F1c2luZyB0aGUgYnVpbGQgdG8gZmFpbAo+PiB3aGVuIGhvc3QtcHl0aG9uLXdo
ZWVsIGlzIG5vdCBhdmFpbGFibGUuCj4gQW5kIGRvZXMgcHl0aG9uLWZhcmFtYS1ub3RpZmljYXRp
b25zJ3MgcHlwcm9qZWN0LnRvbWwgbGlzdHMgd2hlZWwKPiBiZWNhdXNlIGl0J3MgcmVhbGx5IG5l
ZWRlZCwgb3IgaXQncyBhbiBvdmVyc2lnaHQgZnJvbSB1cHN0cmVhbT8KPgo+IFRoYW5rcyEKPgo+
IFRob21hcwpIaSBUaG9tYXMsCgpUaGFua3MgZm9yIHlvdXIgcmV2aWV3IQoKSXQgYXBwZWFycyB0
byBiZSBhIHJlZHVuZGFudCBidWlsZCByZXF1aXJlbWVudCBpbiB1cHN0cmVhbSdzCnB5cHJvamVj
dC50b21sLiBGYXJhbWEgTm90aWZpY2F0aW9ucyBkb2VzIG5vdCB1c2Ugd2hlZWwgZGlyZWN0bHks
CmFuZCB3aGVlbCBpcyBub3QgYSBydW50aW1lIGRlcGVuZGVuY3kgZWl0aGVyLgoKSSB0ZXN0ZWQg
RmFyYW1hIE5vdGlmaWNhdGlvbnMgMC4wLjYgbG9jYWxseSB1c2luZyBCdWlsZHJvb3QncyBob3N0
ClB5dGhvbiAzLjE1LjMgYW5kIHNldHVwdG9vbHMgODQuMi4xLCB3aGljaCBidW5kbGVzIHdoZWVs
IDAuNDYuMwppbnRlcm5hbGx5LgoKQWZ0ZXIgcmVtb3Zpbmcgd2hlZWwgZnJvbSBidWlsZC1zeXN0
ZW0ucmVxdWlyZXMsIHRoZSBwYWNrYWdlCmJ1aWxkcyBzdWNjZXNzZnVsbHkgd2l0aG91dCBhIHNl
cGFyYXRlbHkgaW5zdGFsbGVkIHdoZWVsIHBhY2thZ2UuClRoZSByZXN1bHRpbmcgLndobCBmaWxl
IGlzIGJ5dGUtZm9yLWJ5dGUgaWRlbnRpY2FsIHRvIHRoZSBvbmUKYnVpbHQgd2l0aCB3aGVlbCBp
bnN0YWxsZWQuCgpJIHNlZSB0d28gcG9zc2libGUgYXBwcm9hY2hlcyB0byBmaXhpbmcgdGhlIGF1
dG9idWlsZGVyIGZhaWx1cmVzCndpdGhvdXQgd2FpdGluZyBmb3IgYSBuZXcgdXBzdHJlYW0gcmVs
ZWFzZS4KCjEuIEtlZXAgdGhlIGV4cGxpY2l0IGRlcGVuZGVuY3kgb24gaG9zdC1weXRob24td2hl
ZWwgaW4gQnVpbGRyb290CsKgIMKgZm9yIG5vdywgYW5kIHJlbW92ZSBpdCBvbmNlIHdlIHVwZGF0
ZSB0byBhbiB1cHN0cmVhbSByZWxlYXNlCsKgIMKgdGhhdCBubyBsb25nZXIgcmVxdWlyZXMgd2hl
ZWwuCgoyLiBDYXJyeSBhIHBhdGNoIGluIEJ1aWxkcm9vdCB0byByZW1vdmUgdGhlIHJlZHVuZGFu
dCB3aGVlbArCoCDCoHJlcXVpcmVtZW50IGZyb20gcHlwcm9qZWN0LnRvbWwgYW5kIHN1Ym1pdCB0
aGUgc2FtZSBjaGFuZ2UKwqAgwqB1cHN0cmVhbS4KCkkgYW0gaGFwcHkgdG8gZ28gd2l0aCBlaXRo
ZXIgYXBwcm9hY2guIFdoaWNoIG9uZSB3b3VsZCB5b3UgcHJlZmVyPwoKLS0gCkJlc3QgcmVnYXJk
cywKWHVrYWkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9s
aXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
