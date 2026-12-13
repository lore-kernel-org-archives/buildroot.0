Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E59606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LU+PXbZh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gRT4SywD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 84D7D60699;
	Sun, 13 Dec 2026 22:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cZ4iruh5ApOz; Sun, 13 Dec 2026 22:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C60EC60707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199449;
	b=bJEy9JBv6VxEA2143cv1SducOlvfwQA+XS+OSNE4bIjgPsPliWbk8oyIDxjoJV8NHDI/
	 QZwxK9mK3PPOwA3IWW5dXin2av58v0n1KqWSHCda/ZNcOQVfIUX2CNoujRgAWcg23pqyD
	 bX1vmWVi4qHrWu7dKHqrM1oNXAankB/txXSxl0WdCMofBBbw+FJvu/um/YkWxEYAvgYW2
	 flJs0Sfcaf2gSyuyDsIgVKOlztRnuba9lUpSOY+88oullVKptxHxynn16mfOg92RnZ4xA
	 cwc7djpgB11b18CGS/KLN1IPZN7vh9hRiKsvxQhoBBIiP6+S+nxL5ojy1/oufBt8Tig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=xSq6qBxRxh8c3iYdWBmw5501TnSeLr9m5uLRWMTFmfo=;
	b=YgW4usz0dLL8IoAmJ5zPnlfhbPiBRcSjG39lWeaUJoLYxt17i7P4BMYbRbOf3aOKXG4g
	 u2wcgeTenr8cyKBoDU95V5egZADvkBL/v8WemXIeXROYGPKv0jG1sqpJSrNRyuQVsIxg2
	 XmCIeqgt4pBhopiBpapTi0GV8S5qDboZ2jSTXANJcK2jfohgbJHal9aVx0n+OxUOrwWli
	 r3OCO3X3n0bk13LHMLOI/j7J9ZZVMtW7zYF3UK/yCYDEt7BaKwCGqEwY5XAjceLKov6L6
	 CKir5gDkmCP5PAFn0SBkEoZQVCWPFIthMDD8octOw2Uf2NArggRMEAdBCTFJgJDCw2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gRT4SywD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199449;
	bh=xSq6qBxRxh8c3iYdWBmw5501TnSeLr9m5uLRWMTFmfo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LU+PXbZhIL4IQdi0aLP8LYBYPkqExY2N26HlL3Gaqq4eWWULS1cvNDhlnjKv12uF8
	 m8XIMFZaWy0sWyVx55HyrNs/wr4reySoFEONiSmRhfvj9g4lccHlj3XuiZr4wJ3BuI
	 DZZnFDk6hxZ0cXT6u7WQqSi5RHgoXhgSQHLeW+MsMxJaVecEjdkyer7a98TJMjz/yt
	 dvbFj87WR+K+M0nN4E7PH3mz261x4GCqAv9+3EYvnCgvt4YexD+FSNKSYbG9zNwyvX
	 oLGt/6uj2x/Ye/4EK09b/8tHa8y1Nu+kgKmESThk+kYYKO9BpLPghJIrl/x/MVcvj8
	 w1UXX58hgDTbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C60EC60707;
	Sun, 13 Dec 2026 22:04:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0751FF3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EC0A3605DA
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6gYGYUebTf62 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9DE9660699
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gRT4SywD
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9DE9660699
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:00 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfixYDUsW41bcrfixfQg5; Sun, 13 Dec 2026 23:03:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199438; bh=brT6Ji0h5lp2lSREZimalNbL4LJqa4OrCt40MSVrZlg=;
 h=From:To:Subject:Date:MIME-Version;
 b=gRT4SywDVZoPzkp/y7+x7iiWuNNm4KFv2/brtOkHhTPoR4Em+bloqV66+00/IYj7S
 WfLzj8S5Hth/8/pOgLudj/w5H9T9cJloa1SQ9Nd/ewLbRiWF5Bv/4Ie8Zn1eVUjAin
 Tod8Nu0P4kTy9mVaY2VhDoBa9sp182QFP4IrQ1ADs3NYCUu0dnzolmTf7YQNYIEJ3Q
 dS9bSxnyMMvy3Wolkv1nu4RzyjpSvSfsz6tuJldvpJYsrXl974E2EDCYl9ZkmX67E3
 4jXwVjj+Vu6o4XT4I0uNKL3Ll3VtVLJuXP+HZtMVYpzylNqKL0JtzP3uy9VhZYFJfE
 RbrE/wo0/b0jQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:54 +0100
Message-ID: <8e9f7a05ff42a9ed2a10133e033a74b2975adce2.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJcvfxlBFLTb8jM/+WZZWwqEvZCrncbWrH1f6DEF5Vt1Y9cBGeHmAlvQqnTcXcV6EtlEA/FBX016Hd6J4PzyJ5uOWrsZ2crwLYiJPQVHFR4qkFP+rhf6
 bhYJEZAQLNR9JzclBq/9qV7ic7HhLSovCvXcUDQCrICXuxWUxOW+oKBNNfIF1QfwogHXIbpFIXLCreu/4rRknPjYnEZs8vdrHUey+HpaTcRVPmnfOa6SkYNK
 VPV9cnG74SnkqwjqxMuGwif8CIGji7D04gFhGMiH8LlR1ibbCN2TfBafme8xUSlFcGMk/3rJnwADzookkA8z7bC7Uu6xuUNdwO4U9KY2ZEdopCiAbVRL2Ax5
 yJT9hWxNuAeoL3CMq0AftPECELegfE3daCjCJC/SqGswwO5o1tM=
Subject: [Buildroot] [PATCH v7 10/17] package/dotnet/aspnetcore-runtime-src:
 new package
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a variant of the ASP.NET Core runtime built from source. It is all
managed code, so it is built with the pre-built .NET SDK.

MSBuild needs some NuGet packages. They are all downloaded, and checked,
by Buildroot, and are the only package source of the build, so that it
doesn't need the network.

101 of the 132 libraries are built from source. The other ones
(Microsoft.Extensions.* and System.*) belong to the dotnet/runtime
repository, and are taken from the NuGet packages. The installed files
are the same as the ones of the pre-built runtime.

The ReadyToRun compiler (crossgen2) NuGet package is specific to the
host architecture, so only x86_64 hosts are supported.

On riscv64 and loongarch64, there is no official .NET runtime pack, so
the one built by dotnet-runtime-src is used, and the shared framework is
not precompiled: crossgen2 doesn't support these architectures.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
Changes v6 -> v7:
- bump to 11.0.1, and the NuGet packages of the build to the ones that
  11.0.1 restores (with the 10.0.16 reference pack that the 11.0.101 SDK
  targets)
---
 .../aspnetcore-runtime-src.hash               | 116 +++++++++
 .../aspnetcore-runtime-src.mk                 | 242 ++++++++++++++++++
 package/dotnet/aspnetcore-runtime/Config.in   |  29 ++-
 3 files changed, 383 insertions(+), 4 deletions(-)
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk

diff --git a/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
new file mode 100644
index 0000000000..362446f2c4
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
@@ -0,0 +1,116 @@
+# Locally computed
+sha256  18b53cc27a555c68b32fefb8fe38b40099b64df74d56b3c9acf550754df3ef9b  aspnetcore-runtime-src-11.0.1.tar.gz
+sha256  4efc2a1ec72c30757e5622e11ee30e49e091829f49a06589bd60d4dc7daa50fc  MessagePack-CSharp-be938cda59c823ee4a672d45d1d7d642a3f34396.tar.gz
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.txt
+sha256  fe970484b338399def0b81b24d8a6005122d5c9f559a257c2ad22cbb83644cab  THIRD-PARTY-NOTICES.txt
+
+# NuGet packages, locally computed
+sha256  eaebdaca59cdc565d8ad4e2d883e1b959c309c155bc6c2bd5e9e19bc3868006d  microsoft.bcl.asyncinterfaces.11.0.1.nupkg
+sha256  1b4b40cd3fdf7c36f8eaf2ef90d2170818126d91c5b70d1df8d9e926e1f36eff  microsoft.bcl.cryptography.11.0.1.nupkg
+sha256  f3b9b2bab0bf8cc717d5fdf6d7aee3ec54e36d9e85bd41347acae161319cbd6b  microsoft.bcl.hashcode.6.0.0.nupkg
+sha256  d82687f3d2dc3ce5f227c813a90081ca086d4aeab9eff6dd74ee530e4ac4a48c  microsoft.build.framework.17.12.50.nupkg
+sha256  963941d000edcac364187948742153a7e4ea8530fefe0c917d0cd9e3445dce19  microsoft.build.utilities.core.17.12.50.nupkg
+sha256  0861306dde5750af16f57cfbfdddbc2faba6b06d188f61e820eaf34cabd7fcc7  microsoft.codeanalysis.analyzers.5.10.0-1.26365.3.nupkg
+sha256  04e7262f49eb37f454a188d99c763d5761a19a9d653ab2ce250b86ec732c463f  microsoft.codeanalysis.common.5.11.0-1.26420.103.nupkg
+sha256  c2a5af72a44286c6b871f11afbd97ce228f2b39ace0327219413bf8a9f9678d2  microsoft.codeanalysis.csharp.5.11.0-1.26420.103.nupkg
+sha256  b103d7505a641f7011129b9d0b9a592d47fc643691e12d0ec7a85e69d361693b  microsoft.codeanalysis.publicapianalyzers.3.3.3.nupkg
+sha256  b9fc1930c3ad20813d3273304ccee72b22237e2e7ca8bbb481d5ee497a2f21d8  microsoft.dotnet.arcade.sdk.11.0.0-beta.26562.103.nupkg
+sha256  df2a2a473882ec0993a56766a6003ecc6d3a4e782ee9a2bbe297010352461121  microsoft.dotnet.build.tasks.installers.11.0.0-beta.26562.103.nupkg
+sha256  0cc427024e8f68086d46d86b24ef245d854aa8aea2f0baf56d8852ef0127f2b0  microsoft.dotnet.build.tasks.templating.11.0.0-beta.26562.103.nupkg
+sha256  f250ecba5f6292ad113b9267ec0cb9e92893413e18e1727029fb37397bc17095  microsoft.dotnet.sharedframework.sdk.11.0.0-beta.26562.103.nupkg
+sha256  141b4758c9ce3856bc3c3c8d61207675912bac58cf95c57e383098ecc44de41f  microsoft.extensions.caching.abstractions.11.0.1.nupkg
+sha256  1de870c30f86e701964eadfb9df7aeb848b241662f781db20f96a7649deff796  microsoft.extensions.caching.memory.11.0.1.nupkg
+sha256  c6bdcb1d5c4c09a393c6b9f847de75180b836e5fef815a3809d0787cd5c15719  microsoft.extensions.configuration.11.0.1.nupkg
+sha256  a5d40f11975aae080e99dfd0b55c7716d0bf5a73d79431f4c1802b696db16798  microsoft.extensions.configuration.abstractions.11.0.1.nupkg
+sha256  b9aafd6a78db42657a302089324042908670d77c8b375603015a27ee3630cc39  microsoft.extensions.configuration.binder.11.0.1.nupkg
+sha256  5ae79bcadb102142ab3800e9ab6793e294cf5328609b8d2762ba606cdf25f853  microsoft.extensions.configuration.commandline.11.0.1.nupkg
+sha256  11094ecbbf7091515e23d8c4fb4039e3dcc965ebeb56d12f4ac7cf72953e45d9  microsoft.extensions.configuration.environmentvariables.11.0.1.nupkg
+sha256  cb6c9e66511104e7b0145a725e67455ea482b2012afc38451b25896f2d3c3962  microsoft.extensions.configuration.fileextensions.11.0.1.nupkg
+sha256  174768244ddcfd263d4f663a5d072c22962c51765a3a59e2f0fe07b280f87b61  microsoft.extensions.configuration.ini.11.0.1.nupkg
+sha256  9f24899e205bfeea25f29d7fd94eb274ddc7339b44842f4c040aaa8d98665872  microsoft.extensions.configuration.json.11.0.1.nupkg
+sha256  dbcd44cf68362be6bd8eda81afb4fae5e04264968236547aca8d6db6cc7747c4  microsoft.extensions.configuration.usersecrets.11.0.1.nupkg
+sha256  8e562ea6b1223c4f7ac4d1eab0cc64dca5f9371c673a90ad553ba66ac24edae6  microsoft.extensions.configuration.xml.11.0.1.nupkg
+sha256  e0765b4ab15dc24715b009e8287b73bbf95faeab849b9401eff47594d880eee9  microsoft.extensions.dependencyinjection.11.0.1.nupkg
+sha256  a862f7ea5127c0d7bf82fd34f02ca5a1b2246ada6ec1877ba4501b1ea9c982be  microsoft.extensions.dependencyinjection.abstractions.11.0.1.nupkg
+sha256  bc074df5053d23e485ddcf26b8013928fd25fe07ab3abe9ff89095b81cdc5328  microsoft.extensions.diagnostics.11.0.1.nupkg
+sha256  e9715ac5db0a8c2939ef45385d3cd72e7bd4e1b8b10c04f8afab43c95489673c  microsoft.extensions.diagnostics.abstractions.11.0.1.nupkg
+sha256  c425692703ab722a7c499a32a4a11a9d4e903626afe980edf75a39b8778cc9a6  microsoft.extensions.fileproviders.abstractions.11.0.1.nupkg
+sha256  a0d9b0d3308635b9ef2699a2a2e6740c534d43c2350b88cf4527e99dbf20304f  microsoft.extensions.fileproviders.composite.11.0.1.nupkg
+sha256  5e07ee1bf00a66e8182eddad30dc359eeb242c0514a56f347332445e0fbecef1  microsoft.extensions.fileproviders.physical.11.0.1.nupkg
+sha256  f636f59d5efc9e6b6d2de691e05779399bcc0b8ed976fc6c6a8015d0af45715f  microsoft.extensions.filesystemglobbing.11.0.1.nupkg
+sha256  813fca921982f0f021aed9eac7396cbde41a7c55655f34a517579c6864725743  microsoft.extensions.hosting.11.0.1.nupkg
+sha256  135ffa30d1822b9810f0a622c395ed3501b7274c96ccc445fe6f0afb47ec3b1f  microsoft.extensions.hosting.abstractions.11.0.1.nupkg
+sha256  55e3b3bb5a8e537fa9d7c610b5d1a3855aaa1cac5d62e2fc7db2d960cf0c1a3c  microsoft.extensions.http.11.0.1.nupkg
+sha256  e7305bd9eb625f276bc9f81e94c660b43e54be3451dd4b6002cbd9169bd7ffe7  microsoft.extensions.logging.11.0.1.nupkg
+sha256  c0fa111388834a1bdd5c1b38293e7ba18aee948648cae44eb7794a685c56aa56  microsoft.extensions.logging.abstractions.11.0.1.nupkg
+sha256  c84f69cc4dd88b22c796a07f416fb2de0d794c89d650019c6c8a88e08ada4b6f  microsoft.extensions.logging.configuration.11.0.1.nupkg
+sha256  a30e3b41439e790b2a749775b558bcdd53e45303e773961c44125433ba4a41bd  microsoft.extensions.logging.console.11.0.1.nupkg
+sha256  164c4dbd4a3ac135214d18a61c64a3b10a46189fe8ecda8be2e0ef659953ce61  microsoft.extensions.logging.debug.11.0.1.nupkg
+sha256  43d27eba344870272c4e2e7e0cbf3743adb7f07496b95ed388f89911cc892a5f  microsoft.extensions.logging.eventlog.11.0.1.nupkg
+sha256  639e0e6b994bf501942b2af052726b28c44138379aecf803450f1d2e06381da7  microsoft.extensions.logging.eventsource.11.0.1.nupkg
+sha256  9bfb24ba7022cee1fb582060405b723ae6a91cf1e94c09ca563bebc56ed8d7d6  microsoft.extensions.logging.tracesource.11.0.1.nupkg
+sha256  6dccdd4a64797cb4a5c15b88c0005f5fdd982199b7c59aec054c47355b6e5ba4  microsoft.extensions.options.11.0.1.nupkg
+sha256  56903d8c6af6834f6a286c5eabf0d3976fdb0eb0b5061c2a2681904d13d8e925  microsoft.extensions.options.configurationextensions.11.0.1.nupkg
+sha256  363346e0cce937c4c69aefa625a7762dc6385a97548646779427984849eaffb4  microsoft.extensions.options.dataannotations.11.0.1.nupkg
+sha256  51538ce8eade2e2209d3747d0ea2bbe74038fc3a9610f7116adab711f7b63eb4  microsoft.extensions.primitives.11.0.1.nupkg
+sha256  57f8ad8394d4731c7718367671df1dd23d3e08655fcb531a6d1285eec295d284  microsoft.internal.runtime.aspnetcore.transport.11.0.1-servicing.26562.103.nupkg
+sha256  d46dbab242b683c793f522ce1e5a8f25486ec7b87a2cf1b6e72ac15503605016  microsoft.net.illink.tasks.11.0.1.nupkg
+sha256  6785640385b6bd228065c5897fe7ea35ab1b56ee266a478a8011650ddfdfead3  microsoft.net.stringtools.17.12.50.nupkg
+sha256  8f5ba7647995328d26ba985d03941b9315bd32c6a3941a83ed52bd75e3f236ee  microsoft.netcore.app.crossgen2.linux-x64.11.0.1.nupkg
+sha256  a77bf9e3cd00f9872931e4bc510edf7130a9cbb9c1975cfadcd83c66c3d95819  microsoft.netcore.app.ref.10.0.16.nupkg
+sha256  bfac48f29c233676ff6e96e74f79f7e63cff0ba39bae052ba5ce4fc5a70ca497  microsoft.netcore.app.ref.11.0.1.nupkg
+sha256  0690859a3216f8bd56a7ec1c1d42ad1254b7e10d1d19519ce11dcee69d9e1c20  microsoft.netcore.app.runtime.linux-arm.11.0.1.nupkg
+sha256  2563382d9d73530af95d79e4ffa63cf42a53ab2f1c25d2164fa9e79605d4e90a  microsoft.netcore.app.runtime.linux-arm64.11.0.1.nupkg
+sha256  52865c229ab558ff3934edaa6f63272d32a4376f44ece2073ade795f3a2dce50  microsoft.netcore.app.runtime.linux-musl-arm.11.0.1.nupkg
+sha256  abd768d184bf24472e0c4d7773a376c9d63a1ce8a550af2876c076d76adbde21  microsoft.netcore.app.runtime.linux-musl-arm64.11.0.1.nupkg
+sha256  0b79bf48da76f202017d19db5fa45aa9156cfcd7972384fd16828f7baccae39b  microsoft.netcore.app.runtime.linux-musl-x64.11.0.1.nupkg
+sha256  8459464fb17239f1ed5fa9e32e340afef055f9615da9a70d84b3fe97a17c791f  microsoft.netcore.app.runtime.linux-x64.11.0.1.nupkg
+sha256  15e338d24b5c39b4099389cc612841eb51ff13c07bb4829f97d39b27420e7023  microsoft.netcore.platforms.1.1.0.nupkg
+sha256  ba7aa83abd11198812be0c3db58dadb0247d038459fc2c8bdcedcbb0ac142cc1  microsoft.netcore.platforms.11.0.1-servicing.26562.103.nupkg
+sha256  141a093f90c7645d101ccd312e6f727781c965540eb92a52280f95411a698441  microsoft.netframework.referenceassemblies.1.0.3.nupkg
+sha256  ee692a845743500910855d4c330ca6e9ef87c16e16f740e4474d187185d66e21  microsoft.netframework.referenceassemblies.net462.1.0.3.nupkg
+sha256  f64ca53c67ca65ce7cc85a8d29aefbb2da2672836731e1115e8cd62730dc5080  microsoft.win32.registry.5.0.0.nupkg
+sha256  b889a7a8adce48363830f1961b3fdda5164a8695e4f24724cbe3a72dee126367  microsoft.windows.cswin32.0.3.296.nupkg
+sha256  e83bf398dceb1957d698d24daa8a23f986beedb0109727a0ee99b229a525230b  microsoft.windows.sdk.win32docs.0.1.42-alpha.nupkg
+sha256  30cbd0a32553d79214f7710a678eab84ffe1cb1df0578e76bee1677fc39377ad  microsoft.windows.sdk.win32metadata.63.0.31-preview.nupkg
+sha256  251713165cd5fac0df81428fb67d283a7db949d362be685b4bcfb41dc028ceef  microsoft.windows.sdk.win32metadata.70.0.11-preview.nupkg
+sha256  79079a449d8f621052bcaf13039e411d1c1b77aec4a89cf04d96518d0a619617  microsoft.windows.wdk.win32metadata.0.13.25-experimental.nupkg
+sha256  3eb87644f79bcffb3c0331dbdac3c7837265f2cdf58a7bfd93e431776f77c9ba  netstandard.library.2.0.3.nupkg
+sha256  46ea2fcbd10a817685b85af7ce0c397d12944bdc81209e272de1e05efd33c78a  netstandard.library.ref.2.1.0.nupkg
+sha256  e8c77cc1e5806c43b0f3ed8e9818eadf812382787e727ee0846d8283c5a73ae1  optimization.linux-x64.mibc.runtime.1.0.0-prerelease.26527.2.nupkg
+sha256  c30b3dd2c7e2f4cee4b823d692fd42118309b42ab1f5007f923d329a5b0d6b12  system.buffers.4.5.1.nupkg
+sha256  b00451e91d016fbec091ad1e361f3a7015e1d91d4047f7e48a74455b2a673d79  system.buffers.4.6.1.nupkg
+sha256  fb94b0cc60b6e141d068e9a48a778632c852dc7118fbf1a382d684d32c20823f  system.collections.immutable.10.0.10.nupkg
+sha256  17b3958ca370a6a6d487c95389d6ea256622e3bea7b2af67fba934f90551a37c  system.collections.immutable.8.0.0.nupkg
+sha256  d29493d541e0a5e13ac49ad87f947e53b0302251f7ad50b74a982e8a523f3008  system.componentmodel.annotations.5.0.0.nupkg
+sha256  c61963a9290d424f0332410e0526279fd9730921030eae323bdd748ada6daa21  system.configuration.configurationmanager.8.0.0.nupkg
+sha256  b7eebb48c7cd07be3156566eaaeb4e05da982673d270bc4d0ed53991f71e1df5  system.diagnostics.diagnosticsource.11.0.1.nupkg
+sha256  26369ed2fb126c163cecec8575cce2443a5fc1d5099a4a309aafd1b41292ba6a  system.diagnostics.eventlog.11.0.1.nupkg
+sha256  b914a28992165c9bdf6c9fb82128bebbe1ee9ad7ec589782734a1e5fec38c2a6  system.formats.asn1.11.0.1.nupkg
+sha256  a267f54e7b707e20fd78cddcb1f7b788f8590496ccba287a719222cc1de270a0  system.formats.cbor.11.0.1.nupkg
+sha256  e516c0e1b31edfa82aa056ec125941b9f4981d4ea070f72055427c96e96ebd52  system.io.pipelines.11.0.1.nupkg
+sha256  dec0847f33b8823e4260672d97d657411461c00ada3107ec7bbcb32a845eeb91  system.memory.4.5.4.nupkg
+sha256  10f43da352a29fb2b3188e4edd4dcf5100194c8b526e4f61fe2e2b5623775a22  system.memory.4.5.5.nupkg
+sha256  26078aeb758c9ae985e8bf851f973026061da6a5eb4837204d0c2d2204c72955  system.memory.4.6.3.nupkg
+sha256  8a5eddaf9553fd058383fd1cba1fb812cdaef0b63fffeaaa898f416666314aeb  system.net.sockets.4.3.0.nupkg
+sha256  6ae5d02b67e52ff2699c1feb11c01c526e2f60c09830432258e0809486aabb65  system.numerics.vectors.4.4.0.nupkg
+sha256  2bc500a86dcb02f2032d6d877f9e2d6e9e4a79080e57239b4198679d4031f2c7  system.numerics.vectors.4.6.1.nupkg
+sha256  0af7074299fa40e6005ec3148bdca079c395c2c543608c2ae29521a72ade73dc  system.reflection.metadata.10.0.10.nupkg
+sha256  96764c52a44ee1161151e48ef07489f72047a851cb55b99e9f01d6908536d1a9  system.runtime.compilerservices.unsafe.4.5.3.nupkg
+sha256  6c41b53e70e9eee298cff3a02ce5acdd15b04125589be0273f0566026720a762  system.runtime.compilerservices.unsafe.6.0.0.nupkg
+sha256  5f6a7f53af3465f92beb6da873ebe0e496206c313313b98badee4355a6b25937  system.runtime.compilerservices.unsafe.6.1.2.nupkg
+sha256  318a65ebf6720ba8639b359121efa20e895d38c5b599f6f05ec76e0275c82860  system.runtime.interopservices.runtimeinformation.4.3.0.nupkg
+sha256  b9e486f989fcd9ebf1c86067138f4de03fa780e0c35e0a2b9e506d4373a6c39e  system.security.accesscontrol.5.0.0.nupkg
+sha256  a8ec961016cdaf7123c92f9eb451bcff331bb8f8c0f8ef9d8bbd7b24ff42c728  system.security.accesscontrol.6.0.0.nupkg
+sha256  9ce24fdef76641a600d3b4c8dfbdcebd95fab96b211138a9be2e4aa4bee8131a  system.security.cryptography.cng.5.0.0.nupkg
+sha256  75372cb4eaebd155a154d333c68a4e49ba823c36f25da8177716f86d1bc20e0e  system.security.cryptography.pkcs.11.0.1.nupkg
+sha256  7dbd296bdb10c4dfa6af4be75e0d4881bc78f4268ea92f860e44df58d6e852fb  system.security.cryptography.protecteddata.8.0.0.nupkg
+sha256  cd205120566dd6a3834a586736e51c708e2d2d3510873576e125fd1127e27675  system.security.cryptography.xml.11.0.1.nupkg
+sha256  081390c25f6f78592b28ada853c24514488a221fe9f9a24efaaf5373643ff3d6  system.security.principal.windows.5.0.0.nupkg
+sha256  782293570ba60f4e7564472825c0d54469c8180b04bcaa5f1f7c9d2a5b87c66a  system.text.encoding.codepages.7.0.0.nupkg
+sha256  7e308b41cd4f456d08c7921995d8345cabfe2750ea3d27eef698ccc8d069edd1  system.text.encoding.codepages.8.0.0.nupkg
+sha256  2b36195ab34124aede4dd38aa3948cada19225f8e2c6ac91bd1217f871f3244c  system.text.encodings.web.11.0.1.nupkg
+sha256  3cd8a7c857bca9158d5c3972e843788728457926df5d070ec4d4baa76b2c4116  system.text.json.11.0.1.nupkg
+sha256  fb2842576c7a98592b4ae50eff5b8e527eb3dc8349b9d6e1893f06001a79b1c3  system.threading.ratelimiting.11.0.1.nupkg
+sha256  1abc92c7517a021ead7e79d0b7f3c70be75bce0fac7cfe3b38e157d32245ff1a  system.threading.tasks.extensions.4.6.3.nupkg
+sha256  76fd0e366a2b90655fd15d557b0b79504197748358cb578fe3193f6d97bdd9aa  system.valuetuple.4.6.2.nupkg
diff --git a/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk
new file mode 100644
index 0000000000..46ad68a7a3
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk
@@ -0,0 +1,242 @@
+################################################################################
+#
+# aspnetcore-runtime-src
+#
+################################################################################
+
+ASPNETCORE_RUNTIME_SRC_VERSION = $(DOTNET_VERSION)
+ASPNETCORE_RUNTIME_SRC_SITE = $(call github,dotnet,aspnetcore,v$(ASPNETCORE_RUNTIME_SRC_VERSION))
+ASPNETCORE_RUNTIME_SRC_LICENSE = MIT, Apache-2.0, BSD-2-Clause, \
+	BSD-3-Clause, others
+ASPNETCORE_RUNTIME_SRC_LICENSE_FILES = LICENSE.txt THIRD-PARTY-NOTICES.txt
+ASPNETCORE_RUNTIME_SRC_CPE_ID_VENDOR = microsoft
+ASPNETCORE_RUNTIME_SRC_CPE_ID_PRODUCT = asp.net_core
+ASPNETCORE_RUNTIME_SRC_PROVIDES = aspnetcore-runtime
+ASPNETCORE_RUNTIME_SRC_DEPENDENCIES = host-dotnet-sdk-bin
+
+# Git submodule, not part of the source archive
+ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_VERSION = be938cda59c823ee4a672d45d1d7d642a3f34396
+ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE = MessagePack-CSharp-$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_VERSION).tar.gz
+ASPNETCORE_RUNTIME_SRC_EXTRA_DOWNLOADS = \
+	$(call github,aspnet,MessagePack-CSharp,$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_VERSION))/$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE)
+
+# NuGet packages needed by the build, as name/version. They are all
+# downloaded (and checked) by Buildroot, so that the build doesn't need
+# the network. To update the lists, build without NuGet.config override
+# and look at the packages and the sources in the .nupkg.metadata files
+# of the NUGET_PACKAGES directory.
+ASPNETCORE_RUNTIME_SRC_NUGET_PACKAGES = \
+	microsoft.bcl.asyncinterfaces/11.0.1 \
+	microsoft.bcl.cryptography/11.0.1 \
+	microsoft.bcl.hashcode/6.0.0 \
+	microsoft.build.framework/17.12.50 \
+	microsoft.build.utilities.core/17.12.50 \
+	microsoft.codeanalysis.publicapianalyzers/3.3.3 \
+	microsoft.extensions.caching.abstractions/11.0.1 \
+	microsoft.extensions.caching.memory/11.0.1 \
+	microsoft.extensions.configuration/11.0.1 \
+	microsoft.extensions.configuration.abstractions/11.0.1 \
+	microsoft.extensions.configuration.binder/11.0.1 \
+	microsoft.extensions.configuration.commandline/11.0.1 \
+	microsoft.extensions.configuration.environmentvariables/11.0.1 \
+	microsoft.extensions.configuration.fileextensions/11.0.1 \
+	microsoft.extensions.configuration.ini/11.0.1 \
+	microsoft.extensions.configuration.json/11.0.1 \
+	microsoft.extensions.configuration.usersecrets/11.0.1 \
+	microsoft.extensions.configuration.xml/11.0.1 \
+	microsoft.extensions.dependencyinjection/11.0.1 \
+	microsoft.extensions.dependencyinjection.abstractions/11.0.1 \
+	microsoft.extensions.diagnostics/11.0.1 \
+	microsoft.extensions.diagnostics.abstractions/11.0.1 \
+	microsoft.extensions.fileproviders.abstractions/11.0.1 \
+	microsoft.extensions.fileproviders.composite/11.0.1 \
+	microsoft.extensions.fileproviders.physical/11.0.1 \
+	microsoft.extensions.filesystemglobbing/11.0.1 \
+	microsoft.extensions.hosting/11.0.1 \
+	microsoft.extensions.hosting.abstractions/11.0.1 \
+	microsoft.extensions.http/11.0.1 \
+	microsoft.extensions.logging/11.0.1 \
+	microsoft.extensions.logging.abstractions/11.0.1 \
+	microsoft.extensions.logging.configuration/11.0.1 \
+	microsoft.extensions.logging.console/11.0.1 \
+	microsoft.extensions.logging.debug/11.0.1 \
+	microsoft.extensions.logging.eventlog/11.0.1 \
+	microsoft.extensions.logging.eventsource/11.0.1 \
+	microsoft.extensions.logging.tracesource/11.0.1 \
+	microsoft.extensions.options/11.0.1 \
+	microsoft.extensions.options.configurationextensions/11.0.1 \
+	microsoft.extensions.options.dataannotations/11.0.1 \
+	microsoft.extensions.primitives/11.0.1 \
+	microsoft.net.illink.tasks/11.0.1 \
+	microsoft.net.stringtools/17.12.50 \
+	microsoft.netcore.app.crossgen2.linux-x64/11.0.1 \
+	microsoft.netcore.app.ref/10.0.16 \
+	microsoft.netcore.app.ref/11.0.1 \
+	microsoft.netcore.platforms/1.1.0 \
+	microsoft.netframework.referenceassemblies/1.0.3 \
+	microsoft.netframework.referenceassemblies.net462/1.0.3 \
+	microsoft.win32.registry/5.0.0 \
+	microsoft.windows.cswin32/0.3.296 \
+	microsoft.windows.sdk.win32docs/0.1.42-alpha \
+	microsoft.windows.sdk.win32metadata/63.0.31-preview \
+	microsoft.windows.sdk.win32metadata/70.0.11-preview \
+	microsoft.windows.wdk.win32metadata/0.13.25-experimental \
+	netstandard.library/2.0.3 \
+	netstandard.library.ref/2.1.0 \
+	system.buffers/4.5.1 \
+	system.buffers/4.6.1 \
+	system.collections.immutable/10.0.10 \
+	system.collections.immutable/8.0.0 \
+	system.componentmodel.annotations/5.0.0 \
+	system.configuration.configurationmanager/8.0.0 \
+	system.diagnostics.diagnosticsource/11.0.1 \
+	system.diagnostics.eventlog/11.0.1 \
+	system.formats.asn1/11.0.1 \
+	system.formats.cbor/11.0.1 \
+	system.io.pipelines/11.0.1 \
+	system.memory/4.5.4 \
+	system.memory/4.5.5 \
+	system.memory/4.6.3 \
+	system.net.sockets/4.3.0 \
+	system.numerics.vectors/4.4.0 \
+	system.numerics.vectors/4.6.1 \
+	system.reflection.metadata/10.0.10 \
+	system.runtime.compilerservices.unsafe/4.5.3 \
+	system.runtime.compilerservices.unsafe/6.0.0 \
+	system.runtime.compilerservices.unsafe/6.1.2 \
+	system.runtime.interopservices.runtimeinformation/4.3.0 \
+	system.security.accesscontrol/5.0.0 \
+	system.security.accesscontrol/6.0.0 \
+	system.security.cryptography.cng/5.0.0 \
+	system.security.cryptography.pkcs/11.0.1 \
+	system.security.cryptography.protecteddata/8.0.0 \
+	system.security.cryptography.xml/11.0.1 \
+	system.security.principal.windows/5.0.0 \
+	system.text.encoding.codepages/7.0.0 \
+	system.text.encoding.codepages/8.0.0 \
+	system.text.encodings.web/11.0.1 \
+	system.text.json/11.0.1 \
+	system.threading.ratelimiting/11.0.1 \
+	system.threading.tasks.extensions/4.6.3 \
+	system.valuetuple/4.6.2
+
+# The runtime pack of the target. When there is no official one, it is
+# the one built by dotnet-runtime-src.
+ifeq ($(BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS),y)
+ASPNETCORE_RUNTIME_SRC_NUGET_PACKAGES += \
+	microsoft.netcore.app.runtime.$(DOTNET_RID)/$(ASPNETCORE_RUNTIME_SRC_VERSION)
+else
+ASPNETCORE_RUNTIME_SRC_DEPENDENCIES += dotnet-runtime-src
+ASPNETCORE_RUNTIME_SRC_LOCAL_NUGET_PACKAGES = \
+	$(STAGING_DIR)/usr/share/dotnet/nuget/Microsoft.NETCore.App.Runtime.$(DOTNET_RID).$(ASPNETCORE_RUNTIME_SRC_VERSION).nupkg
+endif
+
+# Packages that are only available from the .NET build feeds
+ASPNETCORE_RUNTIME_SRC_NUGET_DOTNET_ENG = \
+	microsoft.dotnet.arcade.sdk/11.0.0-beta.26562.103 \
+	microsoft.dotnet.build.tasks.installers/11.0.0-beta.26562.103 \
+	microsoft.dotnet.build.tasks.templating/11.0.0-beta.26562.103 \
+	microsoft.dotnet.sharedframework.sdk/11.0.0-beta.26562.103
+ASPNETCORE_RUNTIME_SRC_NUGET_DOTNET_TOOLS = \
+	microsoft.codeanalysis.analyzers/5.10.0-1.26365.3 \
+	microsoft.codeanalysis.common/5.11.0-1.26420.103 \
+	microsoft.codeanalysis.csharp/5.11.0-1.26420.103
+ASPNETCORE_RUNTIME_SRC_NUGET_DOTNET11_TRANSPORT = \
+	microsoft.internal.runtime.aspnetcore.transport/11.0.1-servicing.26562.103 \
+	microsoft.netcore.platforms/11.0.1-servicing.26562.103 \
+	optimization.linux-x64.mibc.runtime/1.0.0-prerelease.26527.2
+
+# $(1): feed base URL, $(2): packages, as name/version
+ASPNETCORE_RUNTIME_SRC_NUGET_URLS = \
+	$(foreach p,$(2),$(1)/$(p)/$(subst /,.,$(p)).nupkg)
+
+ASPNETCORE_RUNTIME_SRC_DNCENG = https://pkgs.dev.azure.com/dnceng/public/_packaging
+
+ASPNETCORE_RUNTIME_SRC_EXTRA_DOWNLOADS += \
+	$(call ASPNETCORE_RUNTIME_SRC_NUGET_URLS,https://api.nuget.org/v3-flatcontainer,$(ASPNETCORE_RUNTIME_SRC_NUGET_PACKAGES)) \
+	$(foreach f,dotnet-eng dotnet-tools dotnet11-transport,\
+		$(call ASPNETCORE_RUNTIME_SRC_NUGET_URLS,$(ASPNETCORE_RUNTIME_SRC_DNCENG)/$(f)/nuget/v3/flat2,$(ASPNETCORE_RUNTIME_SRC_NUGET_$(call UPPERCASE,$(f)))))
+
+define ASPNETCORE_RUNTIME_SRC_EXTRACT_MESSAGEPACK
+	mkdir -p $(@D)/src/submodules/MessagePack-CSharp
+	$(call suitable-extractor,$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE)) \
+		$(ASPNETCORE_RUNTIME_SRC_DL_DIR)/$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE) | \
+		$(TAR) --strip-components=1 -C $(@D)/src/submodules/MessagePack-CSharp $(TAR_OPTIONS) -
+endef
+ASPNETCORE_RUNTIME_SRC_POST_EXTRACT_HOOKS += ASPNETCORE_RUNTIME_SRC_EXTRACT_MESSAGEPACK
+
+# Use the host .NET SDK, and only the NuGet packages downloaded by
+# Buildroot: restoring any other package fails.
+define ASPNETCORE_RUNTIME_SRC_CONFIGURE_CMDS
+	$(SED) '/"sdk": {/,/}/s/"version": "[^"]*"/"version": "$(DOTNET_SDK_VERSION)"/' \
+		$(@D)/global.json
+	rm -rf $(@D)/buildroot-nuget
+	mkdir -p $(@D)/buildroot-nuget
+	cp $(foreach u,$(filter %.nupkg,$(ASPNETCORE_RUNTIME_SRC_EXTRA_DOWNLOADS)),\
+		$(ASPNETCORE_RUNTIME_SRC_DL_DIR)/$(notdir $(u))) \
+		$(ASPNETCORE_RUNTIME_SRC_LOCAL_NUGET_PACKAGES) \
+		$(@D)/buildroot-nuget/
+	printf '%s\n' \
+		'<?xml version="1.0" encoding="utf-8"?>' \
+		'<configuration>' \
+		'<packageSources>' \
+		'<clear />' \
+		'<add key="buildroot" value="$(@D)/buildroot-nuget" />' \
+		'</packageSources>' \
+		'</configuration>' \
+		> $(@D)/NuGet.config
+endef
+
+ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD = \
+	cd $(@D) && $(HOST_DOTNET_SDK_BIN_ENV) \
+		DOTNET_CLI_HOME=$(@D)/buildroot-home \
+		NUGET_PACKAGES=$(@D)/buildroot-packages \
+		$(HOST_DIR)/bin/dotnet build
+
+# - BuildNodeJS: the JavaScript files are not part of the shared
+#   framework
+# - DotNetFinalVersionKind: use the release version, without suffix
+# - EnableSourceLink, EnableSourceControlManagerQueries: the source is
+#   not a Git repository
+# - NuGetAudit: needs the network
+ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS = \
+	-c Release \
+	-maxcpucount:$(PARALLEL_JOBS) \
+	-nodeReuse:false \
+	-verbosity:minimal \
+	-p:BuildNodeJS=false \
+	-p:DotNetFinalVersionKind=release \
+	-p:EnableSourceControlManagerQueries=false \
+	-p:EnableSourceLink=false \
+	-p:NuGetAudit=false \
+	-p:TargetArchitecture=$(DOTNET_ARCH) \
+	-p:TargetOsName=$(DOTNET_OS) \
+	-p:UseSharedCompilation=false
+
+# The crossgen2 compiler can only precompile the shared framework for
+# the architectures that have official binaries.
+ifneq ($(BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS),y)
+ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS += -p:CrossgenOutput=false
+endif
+
+# The Directory.Build.* files generated by the first project are used by
+# all the other ones.
+define ASPNETCORE_RUNTIME_SRC_BUILD_CMDS
+	$(ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD) \
+		eng/tools/GenerateFiles/GenerateFiles.csproj \
+		$(ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS) -t:Restore
+	$(ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD) \
+		eng/tools/GenerateFiles/GenerateFiles.csproj \
+		$(ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS) -t:GenerateDirectoryBuildFiles
+	$(ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD) \
+		src/Framework/App.Runtime/src/Microsoft.AspNetCore.App.Runtime.sfxproj \
+		$(ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS)
+endef
+
+define ASPNETCORE_RUNTIME_SRC_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/usr/share/dotnet/shared
+	cp -a $(@D)/artifacts/obj/SharedFx.Layout/Release/$(DOTNET_RID)/shared/Microsoft.AspNetCore.App \
+		$(TARGET_DIR)/usr/share/dotnet/shared/
+endef
+
+$(eval $(generic-package))
diff --git a/package/dotnet/aspnetcore-runtime/Config.in b/package/dotnet/aspnetcore-runtime/Config.in
index 7df4050621..f4d06ea99c 100644
--- a/package/dotnet/aspnetcore-runtime/Config.in
+++ b/package/dotnet/aspnetcore-runtime/Config.in
@@ -1,7 +1,6 @@
 config BR2_PACKAGE_ASPNETCORE_RUNTIME
 	bool "aspnetcore-runtime"
 	depends on BR2_PACKAGE_DOTNET_RUNTIME
-	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS # pre-built
 	help
 	  The ASP.NET Core runtime (the Microsoft.AspNetCore.App shared
 	  framework), needed to execute ASP.NET Core applications.
@@ -13,11 +12,32 @@ config BR2_PACKAGE_ASPNETCORE_RUNTIME
 
 if BR2_PACKAGE_ASPNETCORE_RUNTIME
 
-# The pre-built runtime provided by Microsoft is the only provider
+choice
+	prompt "aspnetcore-runtime variant"
+	help
+	  Select the ASP.NET Core runtime provider.
+
 config BR2_PACKAGE_ASPNETCORE_RUNTIME_BIN
-	bool
-	default y
+	bool "pre-built"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
 	select BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
+	help
+	  Install the pre-built ASP.NET Core runtime provided by
+	  Microsoft.
+
+config BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC
+	bool "built from source"
+	depends on BR2_HOSTARCH = "x86_64" # crossgen2 NuGet package
+	select BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
+	help
+	  Build the ASP.NET Core runtime from source, with the pre-built
+	  .NET SDK provided by Microsoft.
+
+	  The libraries that come from the dotnet/runtime repository
+	  (Microsoft.Extensions.* and System.*) are taken from the
+	  pre-built NuGet packages.
+
+endchoice
 
 config BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
 	bool
@@ -25,5 +45,6 @@ config BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
 config BR2_PACKAGE_PROVIDES_ASPNETCORE_RUNTIME
 	string
 	default "aspnetcore-runtime-bin" if BR2_PACKAGE_ASPNETCORE_RUNTIME_BIN
+	default "aspnetcore-runtime-src" if BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC
 
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
