Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B992606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A1oOMfdR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B5E440B44;
	Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d1V5p9oRY1qr; Fri, 11 Dec 2026 13:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2E84B40B46
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996395;
	b=UXS2cBdX7oDHj/K/a33rEObfZ3Fz7ni4/+Y04gsawacl5I0WfClvWxmnsnTkWZmXUIBk
	 trIrveyG0vQQ8zCpY5X42cj9lto2zmiFP/D9w4zzh502ze6TKyrI03udVyvt0W9VMbx8z
	 1JRHOltZ2XM20ZKCHtdYXo9KlJaqWuAhRwSERraxFMWxRAJHcY1DahBB8rgLg/k8DMqvr
	 R0/TQqvR/DOYyH86hqWTLcoUQRk9sQ3cZtjovQvE280LDt+ax8Z5rt++RuyRtaKkru3KU
	 yjcmO3xjz7I/JPzT6pA6JVVojU0LOd68YKvKp0+SdlGXdmKhPvIhYMEPEsJFchDFuIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nxA+4cHzb9y6Hdc9jvMfCIOy6l7tuc3sZYROOlKubWQ=;
	b=guuKZhvr9OvYk0+Sqf09wMni0o3G8xloQ0vlCjPOnCbro76u1fq8a5G4ViarSCbALGmi
	 jkylAS/bM6peZIsuMmVUiHL2pydoVY5m+w0UN5F7DuSQjwOEwNfKG3VuCMVH8X8Ex12Um
	 Hr7/ZH+Jc1z0olcQvMclWq9rl7Gofcjdba2BSYBmWCNu3Ggr6Csqe0ZSWbXddSqkK6rZT
	 tq8kqhjmqcG8ugwiPjHmay7YOBjhxAVW8O3vKqGxq7knLc3d2t/VA/eL3u7Yq/iMB6y4X
	 6nPLyoXej+Z7YNAEwo6gK9pCE+fS5xpk8Qpid/O2pERtKnCy0y2plHcKeFlZMG7Ax2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996395;
	bh=nxA+4cHzb9y6Hdc9jvMfCIOy6l7tuc3sZYROOlKubWQ=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=A1oOMfdRfD+vAB+62cZFql2k3S3ONp5T5QeWjZwNWaIUpWANXljBYCOZ1xi5JQ3fH
	 66Zq1h8itipuPSNdv3MxTxhDk8f7EOldLSKCC7ukMmE3zlks94Pj9HCj7tbvJ7GxXP
	 u6+vQSzPhWiWYqn++jdVzqewtZ1g9YtbguwI68CCO6e8y3cvQ70NABvrXuxVL19Pk9
	 fU10NGAnwYQyQ9xwyNX19XS5BgMradhAd4WPRY0RIwujfO0NGGPpuOHU6ulexS5inX
	 yXwmRSOd0SCJVOYkwNNlCPMPw4/gWKJNnVrd/G0JkKJKyYVhnNWi8vKTH2fk6s2ukE
	 +KATpqaSkk+0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E84B40B46;
	Fri, 11 Dec 2026 13:39:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0901836A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E395B60623
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Prb7KoNw4zF for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:39:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A937A60627
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mwalle@kernel.org; receiver=<UNKNOWN> 
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A937A60627
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C040A62568;
 Fri, 11 Dec 2026 13:39:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A6B1F0092B;
 Fri, 11 Dec 2026 13:39:45 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:23 +0100
Message-ID: <20261211133936.3760767-1-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 0/9] board/freescale: add i.MX95 19x19 EVK
 support with mainline components
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Walle via buildroot <buildroot@buildroot.org>
Reply-To: Michael Walle <mwalle@kernel.org>
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>, Michael Walle <mwalle@kernel.org>,
 Arnout Vandecappelle <arnout@rnout.be>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciB0aGUgTlhQIGkuTVg5NSAxOXgxOSBFVksgdXNp
bmcgbWFpbmxpbmUKdS1ib290LCBURi1BIGFuZCBMaW51eCBpbnN0ZWFkIG9mIHRoZSBOWFAgQlNQ
LgoKUGxlYXNlIG5vdGUsIHRoYXQgbWFpbmxpbmUgdS1ib290IHVzZXMgYmlubWFuIHRvIGFzc2Vt
YmxlIHRoZSBmaW5hbApmbGFzaC5iaW4gaW1hZ2UuIEZvciB0aGF0LCBpdCBuZWVkcyB2YXJpb3Vz
IGZpcm13YXJlIGJsb2JzOiB0aGUgRERSCnRyYWluaW5nIGZpcm13YXJlLCB0aGUgU3lzdGVtIE1h
bmFnZXIgKGlteC1zbSksIHRoZSBPRUkgKGlteC1vZWkpLAp0aGUgRUxFIGNvbnRhaW5lciBhbmQg
QkwzMS4KCkJpbm1hbiBwaWNrcyB1cCB0aGUgZmlsZXMgZnJvbSB0aGUgaW1hZ2VzIGRpcmVjdG9y
eSAoQklOTUFOX0lORElSUykuClVuZm9ydHVuYXRlbHksIGZvciB0aGUgbnhwLWlteDlpbWFnZSBl
bnRyaWVzIHRoaXMgbmVlZHMgdS1ib290IGNvbW1pdAo1NjJkYmVmZDE4MWEgKCJiaW5tYW46IGlt
eDlpbWFnZTogcmVzcGVjdCBCSU5NQU5fSU5ESVJTIGZvciBleHRlcm5hbApmaWxlcyIpLCB3aGlj
aCBmaXJzdCBhcHBlYXJzIGluIHYyMDI3LjAxLXJjMS4gVGhpcyBpcyB3aHkgdGhlIGxhc3QKcGF0
Y2ggaXMgbWFya2VkIGFzIFJGQyBhbmQgd2lsbCBiZSByZXBvc3RlZCBvbmNlIHRoZSBib290bG9h
ZGVyIGlzCmZpbmFsbHkgcmVsZWFzZWQuCgpXaGlsZSBhdCBpdCwgdXBkYXRlIG15IGVtYWlsIGFk
ZHJlc3MgYW5kIGFkZCBhIG1haWxtYXAgZW50cnkuCgpUaGlzIHNlcmllcyBkZXBlbmRzIG9uIFPD
qWJhc3RpZW4ncyBzZXJpZXMgWzFdOgogIHBhY2thZ2UvZnJlZXNjYWxlLWlteDogRm9yYmlkIERE
UjMgc2VsZWN0aW9uIGZvciBpLk1YOE1QCiAgcGFja2FnZS9mcmVlc2NhbGUtaW14OiBzdWdnZXN0
IExQUERSNFggRERSIGJpbmFyaWVzIG9ubHkgZm9yIGkuTVg5NQoKWzFdIGh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL3IvMjAyNjExMTctaW14LWZpeC1kZHItY2hvaWNlcy12MS0wLTYwOWZmOWMzYWZk
MkBhcm1hZGV1cy5jb20vCgpNaWNoYWVsIFdhbGxlICg5KToKICBERVZFTE9QRVJTOiB1cGRhdGUg
ZW1haWwgZm9yIE1pY2hhZWwgV2FsbGUKICAubWFpbG1hcDogYWRkIGVudHJ5IGZvciBNaWNoYWVs
IFdhbGxlCiAgcGFja2FnZS9mcmVlc2NhbGUtaW14L2Zpcm13YXJlLWlteDogbWFrZSBpLk1YOTUg
RERSIEZXIHZlcnNpb24KICAgIGNvbmZpZ3VyYWJsZQogIHBhY2thZ2UvZnJlZXNjYWxlLWlteC9m
aXJtd2FyZS1pbXg6IGFkZCBpLk1YOTUgTFBERFI1IHN1cHBvcnQKICBwYWNrYWdlL2ZyZWVzY2Fs
ZS1pbXgvZmlybXdhcmUtaW14OiBpbnN0YWxsIHJhdyBpLk1YOTUgRERSIGZpcm13YXJlCiAgYm9v
dC91Ym9vdDogYWxsb3cgZmlybXdhcmUtaW14IGZvciB0aGUgaS5NWDk1CiAgYm9vdC91Ym9vdDog
YWRkIHN1cHBvcnQgZm9yIGlteC1zbQogIGJvb3QvdWJvb3Q6IGFkZCBzdXBwb3J0IGZvciBpbXgt
b2VpCiAgW1JGQ10gY29uZmlncy9pbXg5NS0xOXgxOS1ldmtfZGVmY29uZmlnOiBuZXcgZGVmY29u
ZmlnCgogLm1haWxtYXAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDEg
KwogREVWRUxPUEVSUyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDQgKy0K
IC4uLi9hcm0tdHJ1c3RlZC1maXJtd2FyZS5oYXNoICAgICAgICAgICAgICAgICB8ICAyICsKIC4u
Li9pbXg5NS0xOXgxOS1ldmsvcGF0Y2hlcy9saW51eC9saW51eC5oYXNoICB8ICAyICsKIC4uLi9p
bXg5NS0xOXgxOS1ldmsvcGF0Y2hlcy91Ym9vdC91Ym9vdC5oYXNoICB8ICAyICsKIGJvYXJkL2Zy
ZWVzY2FsZS9pbXg5NS0xOXgxOS1ldmsvcmVhZG1lLnR4dCAgICB8IDY5ICsrKysrKysrKysrKysr
KysrKysKIGJvb3QvdWJvb3QvQ29uZmlnLmluICAgICAgICAgICAgICAgICAgICAgICAgICB8IDM0
ICsrKysrKystLQogYm9vdC91Ym9vdC91Ym9vdC5tayAgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgIDggKysrCiBjb25maWdzL2lteDk1LTE5eDE5LWV2a19kZWZjb25maWcgICAgICAgICAgICAg
fCA0OSArKysrKysrKysrKysrCiBwYWNrYWdlL2ZyZWVzY2FsZS1pbXgvZmlybXdhcmUtaW14L0Nv
bmZpZy5pbiAgfCAxNCArKystCiAuLi4vZmlybXdhcmUtaW14L2Zpcm13YXJlLWlteC5tayAgICAg
ICAgICAgICAgfCAzOCArKysrKysrLS0tCiAxMSBmaWxlcyBjaGFuZ2VkLCAyMDggaW5zZXJ0aW9u
cygrKSwgMTUgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgYm9hcmQvZnJlZXNjYWxl
L2lteDk1LTE5eDE5LWV2ay9wYXRjaGVzL2FybS10cnVzdGVkLWZpcm13YXJlL2FybS10cnVzdGVk
LWZpcm13YXJlLmhhc2gKIGNyZWF0ZSBtb2RlIDEwMDY0NCBib2FyZC9mcmVlc2NhbGUvaW14OTUt
MTl4MTktZXZrL3BhdGNoZXMvbGludXgvbGludXguaGFzaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGJv
YXJkL2ZyZWVzY2FsZS9pbXg5NS0xOXgxOS1ldmsvcGF0Y2hlcy91Ym9vdC91Ym9vdC5oYXNoCiBj
cmVhdGUgbW9kZSAxMDA2NDQgYm9hcmQvZnJlZXNjYWxlL2lteDk1LTE5eDE5LWV2ay9yZWFkbWUu
dHh0CiBjcmVhdGUgbW9kZSAxMDA2NDQgY29uZmlncy9pbXg5NS0xOXgxOS1ldmtfZGVmY29uZmln
CgotLSAKMi40Ny4zCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBz
Oi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
